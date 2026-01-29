import json
import os

from shapely.geometry import shape, Point, mapping
from shapely.prepared import prep
from shapely.ops import transform as shp_transform

# Para transformar CRS
from pyproj import Transformer


BASE_DIR = os.path.dirname(os.path.abspath(__file__))
DATA_DIR = os.path.join(BASE_DIR, "data")
MANZANAS_GEOJSON = os.path.join(DATA_DIR, "manzanas_vina.geojson")

# Cache en memoria (evita leer el archivo siempre)
_CACHE = {
    "loaded": False,
    "features": [],        # lista de dicts: {"prep": ..., "geom": ..., "props": ..., "raw_feature": ...}
    "src_crs": "EPSG:4326" # se detecta al cargar
}

# Transformers (se crean cuando detectamos CRS != 4326)
_TO_SRC = None     # 4326 -> src
_TO_4326 = None    # src -> 4326


def _detect_src_crs_from_first_feature(geojson_obj):
    """
    Heurística:
    - Si las coords parecen lon/lat (x ~ -180..180, y ~ -90..90) => EPSG:4326
    - Si son números grandes (metros) => asumimos UTM 19S (EPSG:32719) típico en Valparaíso/Viña
    """
    feats = geojson_obj.get("features") or []
    if not feats:
        return "EPSG:4326"

    geom = feats[0].get("geometry")
    if not geom:
        return "EPSG:4326"

    # buscar una coordenada "x,y" dentro de la geometría
    def _find_xy(coords):
        # coords puede ser [x,y] o listas anidadas
        if isinstance(coords, (list, tuple)) and len(coords) == 2 and isinstance(coords[0], (int, float)):
            return coords[0], coords[1]
        if isinstance(coords, (list, tuple)):
            for c in coords:
                out = _find_xy(c)
                if out:
                    return out
        return None

    xy = _find_xy(geom.get("coordinates"))
    if not xy:
        return "EPSG:4326"

    x, y = xy
    # lon/lat normal: abs(x) <= 180 y abs(y) <= 90
    if abs(x) <= 180 and abs(y) <= 90:
        return "EPSG:4326"

    # si son metros (UTM), suelen ser muy grandes
    return "EPSG:32719"


def _load_cache():
    global _TO_SRC, _TO_4326

    if _CACHE["loaded"]:
        return

    if not os.path.exists(MANZANAS_GEOJSON):
        print("❌ No existe el archivo:", MANZANAS_GEOJSON)
        _CACHE["loaded"] = True
        return

    try:
        with open(MANZANAS_GEOJSON, encoding="utf-8") as f:
            geo = json.load(f)
    except Exception as e:
        print("❌ Error leyendo GeoJSON:", e)
        _CACHE["loaded"] = True
        return

    src_crs = _detect_src_crs_from_first_feature(geo)
    _CACHE["src_crs"] = src_crs

    # transformers si hay CRS proyectado
    if src_crs != "EPSG:4326":
        _TO_SRC = Transformer.from_crs("EPSG:4326", src_crs, always_xy=True).transform
        _TO_4326 = Transformer.from_crs(src_crs, "EPSG:4326", always_xy=True).transform
    else:
        _TO_SRC = None
        _TO_4326 = None

    feats = geo.get("features", []) or []
    prepared = []

    for feature in feats:
        try:
            geom = shape(feature["geometry"])
            prepared.append({
                "geom": geom,
                "prep": prep(geom),  # acelera contains/covers
                "props": feature.get("properties", {}) or {},
                "raw_feature": feature,  # guardamos el original por si ya está en 4326
            })
        except Exception as e:
            print("⚠️ Error procesando feature:", e)
            continue

    _CACHE["features"] = prepared
    _CACHE["loaded"] = True

    print("✅ Manzanas cargadas:", len(prepared), "| CRS detectado:", src_crs)


def buscar_manzana(lat, lng):
    """
    Busca la manzana censal que contiene (o cubre) el punto.
    Retorna:
    {
        "props": {...},
        "feature": GeoJSON Feature (EN EPSG:4326, listo para Leaflet),
        "bbox": [...]
    }
    o None si no encuentra.
    """
    if lat is None or lng is None:
        return None

    _load_cache()
    if not _CACHE["features"]:
        return None

    # 1) Punto base en lon/lat (x,y) = (lng,lat)
    pt = Point(float(lng), float(lat))

    # 2) Transformar si el dataset estuviera proyectado
    if _CACHE["src_crs"] != "EPSG:4326" and _TO_SRC:
        pt_src = shp_transform(_TO_SRC, pt)
    else:
        pt_src = pt

    # ✅ tolerancia para bordes (en grados)
    EPS = 0.00005  # ~5m aprox

    # 3) Buscar
    for item in _CACHE["features"]:
        try:
            geom = item["geom"]

            # 3.1 intento rápido (incluye bordes)
            if item["prep"].covers(pt_src):
                bbox = list(geom.bounds)

                # salida en 4326 para Leaflet
                if _CACHE["src_crs"] != "EPSG:4326" and _TO_4326:
                    geom_4326 = shp_transform(_TO_4326, geom)
                    feature_out = {
                        "type": "Feature",
                        "properties": item["props"],
                        "geometry": mapping(geom_4326),
                    }
                else:
                    feature_out = item["raw_feature"]

                return {"props": item["props"], "feature": feature_out, "bbox": bbox}

            # 3.2 fallback borde: buffer + intersects
            if geom.intersects(pt_src.buffer(EPS)):
                bbox = list(geom.bounds)

                if _CACHE["src_crs"] != "EPSG:4326" and _TO_4326:
                    geom_4326 = shp_transform(_TO_4326, geom)
                    feature_out = {
                        "type": "Feature",
                        "properties": item["props"],
                        "geometry": mapping(geom_4326),
                    }
                else:
                    feature_out = item["raw_feature"]

                return {"props": item["props"], "feature": feature_out, "bbox": bbox}

        except Exception as e:
            print("⚠️ Error evaluando feature:", e)
            continue

    return None

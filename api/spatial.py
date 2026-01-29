# /home/soulvet/soulvet/api/spatial.py
import json
import os

from shapely.geometry import shape, Point

DATA_PATH = os.path.join(os.path.dirname(__file__), "data", "manzanas_vina.geojson")  # AJUSTA nombre

# Cache en memoria
_FEATURES = None

def _load_features():
    global _FEATURES
    if _FEATURES is None:
        with open(DATA_PATH, "r", encoding="utf-8") as f:
            gj = json.load(f)
        _FEATURES = gj.get("features", [])
    return _FEATURES

def buscar_manzana(lat: float, lng: float):
    """
    Retorna dict:
      {
        "props": {...},
        "feature": <GeoJSON Feature>
      }
    o None si no encuentra.
    """
    pt = Point(lng, lat)  # shapely usa (x=lon, y=lat)
    for feat in _load_features():
        geom = feat.get("geometry")
        if not geom:
            continue
        poly = shape(geom)
        if poly.contains(pt):
            props = feat.get("properties") or {}
            return {"props": props, "feature": feat}
    return None

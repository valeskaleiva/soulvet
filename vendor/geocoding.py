# vendor/geocoding.py
import time
import requests
from django.conf import settings


# -----------------------------
# Geocode (Nominatim)
# -----------------------------
def geocode_address(address: str, comuna: str = "", region: str = "", country: str = "Chile"):
    print("[geocode_address] address=", address, "comuna=", comuna, "region=", region, "country=", country)

    lat, lng = _nominatim_search([address, comuna, region, country])
    print("[geocode_address] full_query result:", lat, lng, "query:", ", ".join([address, comuna, region, country]))

    lat2, lng2 = _nominatim_search([comuna, region, country])
    print("[geocode_address] FALLBACK comuna result:", lat2, lng2, "query:", ", ".join([comuna, region, country]))


    if lat is not None and lng is not None:
        return lat, lng

    return None, None


def _nominatim_search(parts):
    q = ", ".join([p for p in parts if p]).strip()
    if not q:
        return None, None

    url = "https://nominatim.openstreetmap.org/search"
    params = {
    "q": q,
    "format": "json",
    "limit": 1,
    "addressdetails": 1,
    "countrycodes": "cl",
    }


    email = getattr(settings, "NOMINATIM_EMAIL", None)
    if email:
        params["email"] = email

    headers = {"User-Agent": f"soulvet/1.0 ({email or 'no-email-set'})"}

    time.sleep(1.1)  # rate limit Nominatim
    r = requests.get(url, params=params, headers=headers, timeout=15)
    r.raise_for_status()
    data = r.json()

    if not data:
        return None, None

    return float(data[0]["lat"]), float(data[0]["lon"])

def _norm_manzent(mz):
    if mz is None:
        return None
    s = str(mz).strip()
    return s[:-2] if s.endswith(".0") else s
# -----------------------------
# Manzana (LOCAL GeoJSON) ✅
# -----------------------------
def get_manzana_local(lat: float, lng: float):
    try:
        from mapa.spatial import buscar_manzana

        res = buscar_manzana(float(lat), float(lng))
        props = (res or {}).get("props") or {}

        manzent = _norm_manzent(props.get("MANZENT"))
        print("DEBUG get_manzana_local:", lat, lng, "=>", manzent)

        return manzent

    except Exception as e:
        print("ERROR get_manzana_local:", repr(e))
        return None




# -----------------------------
# Manzana (HTTP) opcional
# -----------------------------
def get_manzana_http(lat: float, lng: float):
    """
    (Opcional) Si tienes un servicio HTTP público/privado con token.
    """
    try:
        base_url = getattr(settings, "MANZANA_API_URL", None)
        if not base_url:
            return None

        params = {"lat": lat, "lng": lng}
        r = requests.get(base_url, params=params, timeout=15)
        r.raise_for_status()
        data = r.json()

        manzent = None
        if isinstance(data, dict):
            if isinstance(data.get("props"), dict):
                manzent = data["props"].get("MANZENT")
            if not manzent:
                manzent = data.get("MANZENT")

        if manzent is None:
            return None

        s = str(manzent).strip()
        return s[:-2] if s.endswith(".0") else s
    except Exception as e:
        print("ERROR get_manzana_http:", e)
        return None


# -----------------------------
# Geocode + Manzana ✅ (usa LOCAL)
# -----------------------------
def geocode_with_manzana(address: str, comuna: str = "", region: str = "", country: str = "Chile"):
    lat, lng = geocode_address(address, comuna, region, country)
    if lat is None or lng is None:
        return None, None, None

    manzana = get_manzana_local(lat, lng)  # ✅ aquí usamos LOCAL
    return lat, lng, manzana

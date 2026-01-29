import requests

from django.conf import settings
from django.contrib.admin.views.decorators import staff_member_required
from django.http import JsonResponse
from django.shortcuts import render
from django.views.decorators.http import require_GET

from mapa.spatial import buscar_manzana

from mapa.geocode import geocode_address


@require_GET
def api_manzana(request):
    token = request.headers.get("X-MANZANA-TOKEN")
    if token != getattr(settings, "MANZANA_API_TOKEN", ""):
        return JsonResponse({"ok": False, "error": "Unauthorized"}, status=401)

def _norm_manzent(mz):
    if mz is None:
        return None
    s = str(mz).strip()
    return s[:-2] if s.endswith(".0") else s


def _no_cache(resp: JsonResponse) -> JsonResponse:
    resp["Cache-Control"] = "no-store, no-cache, must-revalidate, max-age=0"
    resp["Pragma"] = "no-cache"
    return resp


# ✅ SOLO ADMIN (staff / superuser)
@staff_member_required
def mapa_view(request):
    ctx = {
        "lat": request.GET.get("lat", ""),
        "lng": request.GET.get("lng", ""),
        "address": request.GET.get("address", ""),
        "manzana": request.GET.get("manzana", ""),
    }
    return render(request, "mapa/index.html", ctx)


def geocode_address(address: str):
    url = "https://nominatim.openstreetmap.org/search"
    params = {"q": address, "format": "json", "limit": 1}
    headers = {"User-Agent": "soulvet-geocoder/1.0"}

    r = requests.get(url, params=params, headers=headers, timeout=10)
    r.raise_for_status()
    data = r.json()
    if not data:
        return None

    item = data[0]
    return {
        "address": item.get("display_name") or address,
        "lat": float(item["lat"]),
        "lng": float(item["lon"]),
    }


# ✅ SOLO ADMIN
@staff_member_required
@require_GET
def api_manzana(request):
    lat = request.GET.get("lat")
    lng = request.GET.get("lng")

    if lat is None or lng is None:
        return _no_cache(JsonResponse({"error": "lat y lng requeridos"}, status=400))

    try:
        lat_f = float(lat)
        lng_f = float(lng)
    except Exception:
        return _no_cache(JsonResponse({"error": "lat/lng inválidos"}, status=400))

    if not (-90 <= lat_f <= 90) or not (-180 <= lng_f <= 180):
        return _no_cache(JsonResponse({"error": "lat/lng fuera de rango"}, status=400))

    manzana_data = buscar_manzana(lat_f, lng_f)
    if not manzana_data or not manzana_data.get("props"):
        return _no_cache(JsonResponse({"error": "No manzana found"}, status=404))

    props = manzana_data["props"]
    feature = manzana_data.get("feature")

    manzent = _norm_manzent(props.get("MANZENT"))

    return _no_cache(JsonResponse({
        "props": {
            "MANZENT": manzent,
            "COMUNA": props.get("COMUNA"),
            "DISTRITO": props.get("DISTRITO"),
            "n_per": props.get("n_per") or props.get("N_PER") or props.get("POBLACION"),
        },
        "feature": feature,
    }))



from django.http import JsonResponse
from django.views.decorators.http import require_GET
import requests

from .spatial import buscar_manzana


@require_GET
def geocode(request):
    # acepta ?q= o ?address=
    q = (request.GET.get("q") or request.GET.get("address") or "").strip()
    if not q:
        return JsonResponse({"ok": False, "error": "Missing q/address"}, status=400)

    # DEBUG: ver en logs qué llega realmente
    print("[api.geocode] q =", q)

    # Geocode con Nominatim
    url = "https://nominatim.openstreetmap.org/search"
    params = {
        "q": f"{q}, Chile",
        "format": "jsonv2",
        "limit": 3,
        "addressdetails": 1,
        "accept-language": "es",
    }

    # (opcional pero recomendado) viewbox aproximado de Chile para evitar resultados fuera
    # Oeste, Sur, Este, Norte (lon1, lat1, lon2, lat2)
    params["viewbox"] = "-75.7,-56.0,-66.4,-17.5"
    params["bounded"] = 1

    headers = {
        # IMPORTANTE: Nominatim necesita un UA real.
        # Pon un email real tuyo o de tu proyecto para que no te lo bloquee.
        "User-Agent": "SoulVet/1.0 (contact: valeska@soulvet.local)",
        "Referer": "https://soulvet.pythonanywhere.com/",
    }

    try:
        r = requests.get(url, params=params, headers=headers, timeout=15)
        r.raise_for_status()
        data = r.json()
    except Exception as e:
        print("[api.geocode] ERROR nominatim:", e)
        return JsonResponse({"ok": False, "error": f"Nominatim error: {e}"}, status=502)

    if not data:
        return JsonResponse({"ok": False, "error": "No encontrado"}, status=404)

    # Tomamos el primer resultado (más relevante)
    best = data[0]
    lat = float(best["lat"])
    lng = float(best["lon"])
    direccion = best.get("display_name") or q

    print("[api.geocode] OUT lat,lng =", lat, lng)
    print("[api.geocode] OUT display_name =", direccion)

    # Buscar manzana + polígono
    manzana_data = None
    try:
        manzana_data = buscar_manzana(lat, lng)
    except Exception as e:
        print("[api.geocode] ERROR buscar_manzana:", e)
        manzana_data = None

    manzana = None
    manzana_feature = None

    if manzana_data:
        props = manzana_data.get("props") or {}
        manzana = {
            "MANZENT": props.get("MANZENT") or props.get("manzent"),
            "COMUNA": props.get("COMUNA") or props.get("comuna"),
            "DISTRITO": props.get("DISTRITO") or props.get("distrito"),
            "n_per": props.get("n_per") or props.get("N_PER") or props.get("NPER"),
        }
        manzana_feature = manzana_data.get("feature")

    return JsonResponse({
        "ok": True,
        "lat": lat,
        "lng": lng,
        "direccion": direccion,
        "manzana": manzana,
        "manzana_feature": manzana_feature,
        "debug": {
            "q": q,
            "nominatim_count": len(data),
        }
    })

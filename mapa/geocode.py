import requests

def geocode_address(address: str):
    address = (address or "").strip()
    if not address:
        return None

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

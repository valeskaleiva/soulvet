"""#from django.db.models.signals import pre_save
#from django.dispatch import receiver

from .models import Profile


@receiver(pre_save, sender=Profile)
def profile_autogeo(sender, instance: Profile, **kwargs):
    """

    """
    address = (instance.address or "").strip()

    # Si no hay dirección => limpiar
    if not address:
        instance.lat = None
        instance.lng = None
        instance.manzana = None
        return

    # Si ya hay geo completo y no quieres recalcular cada vez, puedes dejar esto:
    # (recalcula solo si falta algo)
    # if instance.lat and instance.lng and instance.manzana:
    #     return

    # Recalcular si cambió address (detectarlo sin DB es difícil en pre_save),
    # así que lo hacemos "si falta geo" o siempre (más confiable para entrega).
    try:
        from mapa.views import geocode_address  # ajusta si tu función está en otro lado
        geo = geocode_address(address)
    except Exception:
        geo = None

    if not geo:
        instance.lat = None
        instance.lng = None
        instance.manzana = None
        return

    lat = geo["lat"]
    lng = geo["lng"]

    instance.lat = lat
    instance.lng = lng

    try:
        from vendor.geocoding import get_manzana
        instance.manzana = get_manzana(lat, lng)
    except Exception:
        instance.manzana = None

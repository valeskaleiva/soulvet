from django.contrib import admin, messages
from django.urls import reverse
from django.utils.html import format_html
from urllib.parse import urlencode

from .models import Profile, Vendor, Preference, Allergy, VendorWeeklyMenu, UserPreference
from mapa.spatial import buscar_manzana  # <- tu función espacial
from mapa.views import geocode_address   # <- tu geocode con nominatim (ajusta si está en otro lado)
from mapa.geocode import geocode_address


@admin.register(Profile)
class ProfileAdmin(admin.ModelAdmin):
    list_display = ("user", "comuna", "address", "manzana", "lat", "lng")
    search_fields = ("user__username", "user__email", "address", "manzana")
    list_select_related = ("user", "country", "region", "provincia", "comuna")
    readonly_fields = ("ver_mapa",)

    fieldsets = (
        (None, {
            "fields": (
                "user",
                "country", "region", "provincia", "comuna",
                ("manzana", "ver_mapa"),
                "lat", "lng",
                "phone",
                "address",
                "zipcode",
                "preferences",
                "allergies",
            )
        }),
    )

    def save_model(self, request, obj, form, change):
        """
        Al guardar en Admin:
        - si hay address => geocode => buscar manzana => guardar lat/lng/manzana
        """
        address = (obj.address or "").strip()

        if not address:
            obj.lat = None
            obj.lng = None
            obj.manzana = None
            super().save_model(request, obj, form, change)
            return

        # 1) GEOCODE address -> lat/lng
        geo = geocode_address(address)
        if not geo:
            obj.lat = None
            obj.lng = None
            obj.manzana = None
            messages.error(request, "❌ No se pudo geocodificar la dirección. Prueba: 'Álvarez 1136, Viña del Mar, Chile'")
            super().save_model(request, obj, form, change)
            return

        lat = geo["lat"]
        lng = geo["lng"]
        obj.lat = lat
        obj.lng = lng

        # 2) MANZANA con buscar_manzana(lat,lng)
        manzana_data = buscar_manzana(lat, lng)
        props = (manzana_data or {}).get("props") or {}
        manzent = props.get("MANZENT")

        obj.manzana = str(manzent) if manzent else None

        if not obj.manzana:
            messages.warning(request, "⚠️ Geocode OK, pero no se encontró MANZENT para ese punto (puede caer fuera del polígono).")

        super().save_model(request, obj, form, change)

    def ver_mapa(self, obj):
        if not obj:
            return "-"

        base_url = reverse("mapa:mapa")
        params = {
            "lat": obj.lat or "",
            "lng": obj.lng or "",
            "address": obj.address or "",
            "manzana": obj.manzana or "",
        }
        url = f"{base_url}?{urlencode(params)}"
        return format_html(

            '<a class="button" style="padding:6px 10px;border:1px solid #666;border-radius:8px;background:#fff;" '
            'href="{}" target="_blank">🗺️ Ver mapa</a>',
            url
        )

    ver_mapa.short_description = "Mapa"


# (opcional) registrar lo demás si no lo tienes
admin.site.register(Vendor)
admin.site.register(Preference)
admin.site.register(Allergy)
admin.site.register(VendorWeeklyMenu)
admin.site.register(UserPreference)

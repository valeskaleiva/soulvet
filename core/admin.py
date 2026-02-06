from django.contrib import admin
from django.contrib.auth.models import User
from django.contrib.auth.admin import UserAdmin

from vendor.models import Profile
from pets.models import Pet   # ✅ IMPORTANTE
from .models import Country


@admin.register(Country)
class CountryAdmin(admin.ModelAdmin):
    list_display = ('name', 'iso_code', 'phone_code', 'currency')
    search_fields = ('name', 'iso_code', 'phone_code')


# ✅ Inline de mascotas dentro del usuario
class PetInline(admin.TabularInline):
    model = Pet
    extra = 0
    fields = ("nombre", "especie", "sexo", "raza", "color", "microchip", "fecha_nacimiento", "foto")
    show_change_link = True


class CustomUserAdmin(UserAdmin):

    # ✅ más seguro: no revienta si no hay profile
    def manzana_usuario(self, obj):
        profile = getattr(obj, "profile", None)
        if not profile:
            return "—"
        return profile.manzana or "—"

    manzana_usuario.short_description = "Manzana"

    list_display = (
        "username",
        "email",
        "first_name",
        "last_name",
        "manzana_usuario",
        "is_staff",
        "is_active",
    )

    # ✅ aquí aparecen las mascotas dentro del usuario
    inlines = [PetInline]


admin.site.unregister(User)
admin.site.register(User, CustomUserAdmin)

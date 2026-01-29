from django.contrib import admin
from django.contrib.auth.models import User
from django.contrib.auth.admin import UserAdmin

from vendor.models import Profile
from .models import Country


@admin.register(Country)
class CountryAdmin(admin.ModelAdmin):
    list_display = ('name', 'iso_code', 'phone_code', 'currency')
    search_fields = ('name', 'iso_code', 'phone_code')


class CustomUserAdmin(UserAdmin):

    def manzana_usuario(self, obj):
        try:
            return obj.profile.manzana or "—"
        except Profile.DoesNotExist:
            return "—"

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


admin.site.unregister(User)
admin.site.register(User, CustomUserAdmin)

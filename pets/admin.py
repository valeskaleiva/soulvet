from django.contrib import admin
from django.urls import reverse
from django.utils.html import format_html
from .models import Pet


@admin.register(Pet)
class PetAdmin(admin.ModelAdmin):
    list_display = (
        "id",
        "thumb",
        "nombre",
        "especie",
        "sexo",
        "owner_link",   # 👈 AQUÍ el cambio importante
        "created_at",
    )

    def thumb(self, obj):
        if obj.foto:
            return format_html(
                '<img src="{}" style="height:40px;width:40px;object-fit:cover;border-radius:8px;" />',
                obj.foto.url
            )
        return "—"
    thumb.short_description = "Foto"

    def owner_link(self, obj):
        url = reverse("admin:auth_user_change", args=[obj.owner.id])
        return format_html('<a href="{}">{}</a>', url, obj.owner.username)

    owner_link.short_description = "Owner"

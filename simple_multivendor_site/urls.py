from django.contrib import admin
from django.urls import path, include
from django.contrib.auth import views as auth_views
from django.conf import settings
from django.conf.urls.static import static

from mapa.views import api_manzana

urlpatterns = [
    path("admin/", admin.site.urls),

    # ✅ API MANZANA (alias root + mapa)
    path("api/manzana/", api_manzana, name="api_manzana_root"),
    path("mapa/", include("mapa.urls")),

    # pets

    path("pets/", include("pets.urls")),

    # apps
    path("location/", include("location.urls")),
    path("", include("core.urls")),
    path("analytics/", include("analytics.urls")),
    path("vendor/", include("vendor.urls")),
    path("cart/", include("cart.urls")),
    path("order/", include("order.urls")),
    path("product/", include("product.urls")),
    path("assistant/", include("assistant.urls")),

    # logout
    path(
        "logout/",
        auth_views.LogoutView.as_view(next_page="core:home"),
        name="logout",
    ),

    # APIs (deja api/ UNA SOLA VEZ)
    path("api/", include("api.urls")),
    path("api/marketing/", include("marketing.urls")),
    path("api/set-location-auto/", include("core.urls")),  # 👈 o déjalo directo si quieres
    # si set_location_auto está en core.views, mejor:
    # path("api/set-location-auto/", core_views.set_location_auto, name="set_location_auto"),

    path("vendorapi/", include("vendorapi.urls")),
    path("vendorpos/", include("vendorpos.urls")),

    path("super-admin/", include("superadmin_panel.urls", namespace="superadmin_panel")),
] + static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)

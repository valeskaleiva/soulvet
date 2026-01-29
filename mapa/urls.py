from django.urls import path
from .views import mapa_view, api_manzana

app_name = "mapa"

urlpatterns = [
    path("", mapa_view, name="mapa"),
    path("api/manzana/", api_manzana, name="api_manzana"),
]

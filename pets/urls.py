from django.urls import path
from .views import my_pets_view, pet_edit_view, pet_delete_view

app_name = "pets"

urlpatterns = [
    path("my/", my_pets_view, name="my_pets"),
    path("<int:pk>/edit/", pet_edit_view, name="pet_edit"),
    path("<int:pk>/delete/", pet_delete_view, name="pet_delete"),
]

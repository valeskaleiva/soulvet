from django import forms
from django.contrib.auth.forms import UserCreationForm
from django.contrib.auth.models import User
import re

from phonenumber_field.formfields import PhoneNumberField
from core.models import Country
from location.models import Region, Provincia, Comuna
from .models import Profile

from product.models import Product, Ingredient


class ProductForm(forms.ModelForm):
    ingredients = forms.ModelMultipleChoiceField(
        queryset=Ingredient.objects.none(),
        required=False,
        widget=forms.CheckboxSelectMultiple,
        label="Ingredientes",
    )

    class Meta:
        model = Product
        fields = ["title", "category", "description", "price", "image", "preferences", "ingredients"]
        widgets = {
            "preferences": forms.CheckboxSelectMultiple(),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)

        self.fields["ingredients"].queryset = (
            Ingredient.objects.select_related("category")
            .order_by("category__ordering", "category__name", "name")
        )

        for name, field in self.fields.items():
            if not isinstance(field.widget, (forms.CheckboxInput, forms.CheckboxSelectMultiple)):
                existing = field.widget.attrs.get("class", "")
                field.widget.attrs["class"] = (existing + " input").strip()


class SignUpForm(UserCreationForm):
    first_name = forms.CharField(max_length=255, required=True, label="Nombre")
    last_name = forms.CharField(max_length=255, required=True, label="Apellido")
    email = forms.EmailField(max_length=255, required=True, label="Correo")

    region = forms.ModelChoiceField(queryset=Region.objects.all(), required=False, label="Región")
    provincia = forms.ModelChoiceField(queryset=Provincia.objects.none(), required=False, label="Provincia")
    comuna = forms.ModelChoiceField(queryset=Comuna.objects.none(), required=False, label="Comuna")

    country = forms.ModelChoiceField(
        queryset=Country.objects.all().order_by("name"),
        empty_label="Selecciona un país",
        required=True,
        widget=forms.Select()
    )

    phone = PhoneNumberField(
        region="CL",
        required=True,
        error_messages={"invalid": "Por favor ingresa un número válido con el código de país."},
        widget=forms.TextInput(attrs={"placeholder": "+56 9 1234 5678"})
    )

    address = forms.CharField(max_length=255, required=True, label="Dirección")
    zipcode = forms.CharField(max_length=255, required=True, label="Código postal")

    class Meta:
        model = User
        fields = (
            "username", "first_name", "last_name", "email",
            "country", "region", "provincia", "comuna",
            "phone", "address", "zipcode",
            "password1", "password2",
        )

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)

        if "region" in self.data:
            try:
                region_id = int(self.data.get("region"))
                self.fields["provincia"].queryset = Provincia.objects.filter(region_id=region_id)
            except (ValueError, TypeError):
                self.fields["provincia"].queryset = Provincia.objects.none()

        if "provincia" in self.data:
            try:
                provincia_id = int(self.data.get("provincia"))
                self.fields["comuna"].queryset = Comuna.objects.filter(provincia_id=provincia_id)
            except (ValueError, TypeError):
                self.fields["comuna"].queryset = Comuna.objects.none()

        for name, field in self.fields.items():
            if not isinstance(field.widget, forms.CheckboxInput):
                existing = field.widget.attrs.get("class", "")
                field.widget.attrs["class"] = (existing + " input").strip()

    def clean_email(self):
        email = (self.cleaned_data.get("email") or "").strip().lower()
        if User.objects.filter(email=email).exists():
            raise forms.ValidationError("Ese email ya existe.")
        return email

    def clean_phone(self):
        country = self.cleaned_data.get("country")
        phone = self.cleaned_data.get("phone")

        if not country:
            raise forms.ValidationError("Debes seleccionar un país.")

        phone_str = str(phone or "").strip()
        phone_str = re.sub(r"[^\d+]", "", phone_str)

        code = (country.phone_code or "").strip() or "+56"
        prefix = (country.mobile_prefix or "").strip()

        if not phone_str.startswith("+"):
            if phone_str.startswith("0"):
                phone_str = phone_str.lstrip("0")
            phone_str = code + phone_str

        if not phone_str.startswith(code):
            raise forms.ValidationError(f"El número debe comenzar con {code} para {country.name}.")

        after_code = phone_str[len(code):]
        if prefix and not after_code.startswith(prefix):
            raise forms.ValidationError(f"En {country.name} los móviles deben comenzar con {prefix} después de {code}.")

        return phone_str

    def save(self, commit=True):
        user = super().save(commit=False)
        user.first_name = self.cleaned_data["first_name"]
        user.last_name = self.cleaned_data["last_name"]
        user.email = self.cleaned_data["email"]

        if commit:
            user.save()

            profile, _ = Profile.objects.get_or_create(user=user)
            profile.country = self.cleaned_data.get("country")
            profile.region = self.cleaned_data.get("region")
            profile.provincia = self.cleaned_data.get("provincia")
            profile.comuna = self.cleaned_data.get("comuna")
            profile.phone = self.cleaned_data.get("phone")
            profile.address = self.cleaned_data.get("address", "")
            profile.zipcode = self.cleaned_data.get("zipcode", "")
            profile.save()  # dispara geocode + manzana en Profile.save()

        return user

from django import forms
from .models import Pet

class PetForm(forms.ModelForm):
    class Meta:
        model = Pet
        exclude = ["owner", "created_at"]
        widgets = {
            "fecha_nacimiento": forms.DateInput(attrs={"type": "date"}),
            "foto": forms.FileInput(attrs={"class": "file-input"}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)

        # clases para los demás campos
        for name, field in self.fields.items():
            widget = field.widget

            if name == "foto":
                continue  # ya lo dejamos como FileInput

            if isinstance(widget, forms.Select):
                widget.attrs.update({"class": ""})
            else:
                widget.attrs.update({"class": "input"})

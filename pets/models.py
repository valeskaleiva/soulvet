from django.db import models
from django.conf import settings

class Pet(models.Model):
    ESPECIE_CHOICES = [
        ("PERRO", "Perro"),
        ("GATO", "Gato"),
    ]
    SEXO_CHOICES = [
        ("MACHO", "Macho"),
        ("HEMBRA", "Hembra"),
    ]

    ESTADO_REPRODUCTIVO_CHOICES = [
        ("fertil", "Fértil"),
        ("castrado", "Castrado/a"),
    ]

    owner = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name="pets"
    )

    nombre = models.CharField(max_length=100)
    microchip = models.CharField(max_length=50, blank=True)
    especie = models.CharField(max_length=10, choices=ESPECIE_CHOICES)
    sexo = models.CharField(max_length=10, choices=SEXO_CHOICES)

    estado_reproductivo = models.CharField(
        max_length=10,
        choices=ESTADO_REPRODUCTIVO_CHOICES
    )

    raza = models.CharField(max_length=100)
    color = models.CharField(max_length=100)
    fecha_nacimiento = models.DateField()

    foto = models.ImageField(upload_to="pets/", blank=True, null=True)

    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"{self.nombre} ({self.especie})"

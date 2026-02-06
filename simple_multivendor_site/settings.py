
import os
from pathlib import Path
from dotenv import load_dotenv

# =========================
# ENV
# =========================
load_dotenv()

MANZANA_API_TOKEN = "practica2026"
MEDIA_URL = "/media/"



BASE_DIR = Path(__file__).resolve().parent.parent

# =========================
# SECURITY
# =========================
SECRET_KEY = os.getenv("SECRET_KEY", "fallback-secret-key")
DEBUG = True  # en producción real -> False

ALLOWED_HOSTS = [
    "soulvet.pythonanywhere.com",
    "nonfimbriate-usha-aerobically.ngrok-free.dev",
]

CSRF_TRUSTED_ORIGINS = [
    "https://nonfimbriate-usha-aerobically.ngrok-free.dev",
    "https://nicolasbriceno.pythonanywhere.com",
]

# =========================
# APPS
# =========================
INSTALLED_APPS = [
    "django.contrib.admin",
    "django.contrib.auth",
    "django.contrib.contenttypes",
    "django.contrib.sessions",
    "django.contrib.messages",
    "django.contrib.staticfiles",
    "django_extensions",

    "widget_tweaks",
    "rest_framework",

    "core",
    "product",
    "cart",
    "order",
    "location",
    "vendor.apps.VendorConfig",
    "vendorapi",
    "vendorpos",
    "offers",
    "marketing",
    "assistant",
    "analytics",
    "botapi",
    "superadmin_panel",
    "mapa",
    "api",
    "pets",
]

# =========================
# GEO / MANZANA
# =========================
NOMINATIM_EMAIL = "ni.briceno@duocuc.cl"

# 👉 API que devuelve MANZENT desde lat/lng
MANZANA_API_URL = "https://soulvet.pythonanywhere.com/mapa/api/manzana/"



# =========================
# MIDDLEWARE
# =========================
MIDDLEWARE = [
    "django.middleware.security.SecurityMiddleware",
    "django.contrib.sessions.middleware.SessionMiddleware",
    "django.middleware.common.CommonMiddleware",
    "django.middleware.csrf.CsrfViewMiddleware",
    "django.contrib.auth.middleware.AuthenticationMiddleware",
    "django.contrib.messages.middleware.MessageMiddleware",
    "django.middleware.clickjacking.XFrameOptionsMiddleware",
    "analytics.middleware.ErrorLoggingMiddleware",
]

# =========================
# URLS / TEMPLATES
# =========================
ROOT_URLCONF = "simple_multivendor_site.urls"

TEMPLATES = [
    {
        "BACKEND": "django.template.backends.django.DjangoTemplates",
        "DIRS": [os.path.join(BASE_DIR, "templates")],
        "APP_DIRS": True,
        "OPTIONS": {
            "context_processors": [
                "django.template.context_processors.debug",
                "django.template.context_processors.request",
                "django.contrib.auth.context_processors.auth",
                "django.contrib.messages.context_processors.messages",
                "product.context_processors.menu_categories",
                "cart.context_processors.cart",
                "core.context_processors.comuna_context",
                "core.context_processors.price_helpers",
            ],
        },
    },
]

WSGI_APPLICATION = "simple_multivendor_site.wsgi.application"

# =========================
# DATABASE
# =========================
DATABASES = {
    "default": {
        "ENGINE": "django.db.backends.mysql",
        "NAME": "soulvet$db_soulvet",
        "USER": "soulvet",
        "PASSWORD": "practica2026",
        "HOST": "soulvet.mysql.pythonanywhere-services.com",
        "PORT": "3306",
        "OPTIONS": {"charset": "utf8mb4"},
    }
}

# =========================
# PASSWORDS
# =========================
AUTH_PASSWORD_VALIDATORS = [
    {"NAME": "django.contrib.auth.password_validation.UserAttributeSimilarityValidator"},
    {"NAME": "django.contrib.auth.password_validation.MinimumLengthValidator"},
    {"NAME": "django.contrib.auth.password_validation.CommonPasswordValidator"},
    {"NAME": "django.contrib.auth.password_validation.NumericPasswordValidator"},
]

# =========================
# I18N
# =========================
LANGUAGE_CODE = "es"
TIME_ZONE = "America/Santiago"
USE_I18N = True
USE_L10N = True
USE_TZ = True

# =========================
# STATIC / MEDIA
# =========================
STATIC_URL = "/static/"
STATICFILES_DIRS = [os.path.join(BASE_DIR, "core/static")]
STATIC_ROOT = os.path.join(BASE_DIR, "staticfiles")

MEDIA_URL = "/media/"
MEDIA_ROOT = BASE_DIR / "media"


# =========================
# AUTH / SESSION
# =========================
LOGIN_URL = "core:login"
LOGOUT_REDIRECT_URL = "core:home"
SESSION_COOKIE_AGE = 86400
CART_SESSION_ID = "cart"

# =========================
# MERCADO PAGO
# =========================
MERCADOPAGO_SANDBOX = True
MERCADOPAGO_PUBLIC_KEY = os.getenv("MERCADOPAGO_PUBLIC_KEY", "")
MERCADOPAGO_ACCESS_TOKEN = os.getenv("MERCADOPAGO_ACCESS_TOKEN", "")
MERCADOPAGO_WEBHOOK_SECRET = os.getenv("MERCADOPAGO_WEBHOOK_SECRET", "")

SITE_URL = "https://nonfimbriate-usha-aerobically.ngrok-free.dev"

# =========================
# EMAIL
# =========================
EMAIL_BACKEND = "django.core.mail.backends.smtp.EmailBackend"
EMAIL_HOST = "smtp.gmail.com"
EMAIL_PORT = 587
EMAIL_USE_TLS = True
EMAIL_HOST_USER = "nicolas.bricenocq@gmail.com"
EMAIL_HOST_PASSWORD = os.getenv("EMAIL_HOST_PASSWORD", "")
DEFAULT_FROM_EMAIL = EMAIL_HOST_USER

# =========================
# OTHER KEYS
# =========================
MANYCHAT_SECRET = os.getenv("MANYCHAT_SECRET", "")
GEMINI_API_KEY = os.getenv("GEMINI_API_KEY", "")

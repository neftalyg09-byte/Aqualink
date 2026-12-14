from django.urls import path
from . import views

urlpatterns = [
    # Fase 1–5
    path('', views.inicio, name='inicio'),
    path('nadador/nuevo/', views.registrar_nadador, name='registrar_nadador'),
    path('nadador/<int:alumno_id>/', views.perfil_nadador, name='perfil_nadador'),
    path('usuarios/nuevo/', views.registrar_usuario, name='registrar_usuario'),

    # Fase 6: Pasaporte Inteligente
    path('pasaporte/<str:codigo>/', views.pasaporte, name='pasaporte'),
    path('pasaporte/<str:codigo>/asistencia/', views.registrar_asistencia, name='registrar_asistencia'),
    path('qr/<str:codigo>.png', views.qr_nadador, name='qr_nadador'),

    # Fase 7: Panel deportivo
    path('nadador/<int:alumno_id>/tiempo/', views.registrar_tiempo, name='registrar_tiempo'),
    path('panel/', views.panel, name='panel'),
]

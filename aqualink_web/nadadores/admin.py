from django.contrib import admin
from .models import Nivel, Alumno, Asistencia, Tiempo, Evaluacion, Incidente


@admin.register(Alumno)
class AlumnoAdmin(admin.ModelAdmin):
    list_display = ('codigo', 'nombre', 'apellidos', 'nivel', 'activo')
    search_fields = ('nombre', 'apellidos', 'codigo')
    list_filter = ('nivel', 'activo')


admin.site.register([Nivel, Asistencia, Tiempo, Evaluacion, Incidente])

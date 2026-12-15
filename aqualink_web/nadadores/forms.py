from django import forms
from .models import Alumno, Tiempo


class AlumnoForm(forms.ModelForm):
    class Meta:
        model = Alumno
        fields = [
            'nombre',
            'apellidos',
            'fecha_nacimiento',
            'tutor_nombre',
            'tutor_telefono',
            'nivel'
        ]

        widgets = {
            'fecha_nacimiento': forms.DateInput(
                attrs={'type': 'date'}
            )
        }


class TiempoForm(forms.ModelForm):
    class Meta:
        model = Tiempo
        fields = ['prueba', 'segundos', 'fecha']
        labels = {
            'segundos': 'Tiempo (segundos)'
        }
        widgets = {
            'fecha': forms.DateInput(
                attrs={'type': 'date'},
                format='%Y-%m-%d'
            )
        }

    def clean_segundos(self):
        segundos = self.cleaned_data['segundos']

        if segundos <= 0:
            raise forms.ValidationError(
                'El tiempo debe ser mayor que 0.'
            )

        return segundos
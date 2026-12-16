from django.db import migrations

NIVELES = [
    (1, 'Principiante', 'Nivel inicial de natación'),
    (2, 'Intermedio', 'Domina los estilos básicos'),
    (3, 'Avanzado', 'Perfecciona técnica y resistencia'),
    (4, 'Competencia', 'Entrenamiento para competir'),
]


def crear_niveles(apps, schema_editor):
    Nivel = apps.get_model('nadadores', 'Nivel')
    for orden, nombre, descripcion in NIVELES:
        Nivel.objects.get_or_create(
            orden=orden,
            defaults={'nombre': nombre, 'descripcion': descripcion},
        )


class Migration(migrations.Migration):

    dependencies = [
        ('nadadores', '0005_completar_relaciones'),
    ]

    operations = [
        migrations.RunPython(crear_niveles, migrations.RunPython.noop),
    ]

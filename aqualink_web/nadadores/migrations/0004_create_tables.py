
from django.db import migrations


def crear_tablas(apps, schema_editor):
    modelos = [
        'Nivel',
        'Alumno',
        'Asistencia',
        'Tiempo',
        'Evaluacion',
        'Incidente',
    ]

    for nombre in modelos:
        modelo = apps.get_model('nadadores', nombre)
        tabla = modelo._meta.db_table

        tablas_existentes = (
            schema_editor.connection.introspection.table_names()
        )

        if tabla not in tablas_existentes:
            schema_editor.create_model(modelo)


class Migration(migrations.Migration):

    dependencies = [
        (
            'nadadores',
            '0003_alter_alumno_options_alter_asistencia_options_and_more',
        ),
    ]

    operations = [
        migrations.AlterModelOptions(
            name='nivel',
            options={
                'managed': True,
                'ordering': ['orden'],
            },
        ),
        migrations.AlterModelOptions(
            name='alumno',
            options={
                'managed': True,
                'ordering': ['apellidos', 'nombre'],
            },
        ),
        migrations.AlterModelOptions(
            name='asistencia',
            options={'managed': True},
        ),
        migrations.AlterModelOptions(
            name='tiempo',
            options={'managed': True},
        ),
        migrations.AlterModelOptions(
            name='evaluacion',
            options={'managed': True},
        ),
        migrations.AlterModelOptions(
            name='incidente',
            options={'managed': True},
        ),
        migrations.RunPython(
            crear_tablas,
            migrations.RunPython.noop,
        ),
    ]

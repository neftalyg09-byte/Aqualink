
from django.contrib import messages
from django.contrib.auth.decorators import login_required
from django.contrib.auth.forms import UserCreationForm
from django.db.models import Q, Min
from django.shortcuts import render, redirect, get_object_or_404

from .forms import AlumnoForm, TiempoForm
from .models import Alumno, Asistencia, Tiempo

import io
import qrcode
import socket

from django.http import HttpResponse
from django.urls import reverse
from django.utils import timezone
from django.views.decorators.http import require_POST
from calendar import monthrange


# ---------------- INICIO Y REGISTRO ----------------

@login_required
def inicio(request):
    busqueda = request.GET.get('q', '')
    alumnos = Alumno.objects.filter(
        activo=True
    ).select_related('nivel')

    if busqueda:
        alumnos = alumnos.filter(
            Q(nombre__icontains=busqueda) |
            Q(apellidos__icontains=busqueda)
        )

    return render(
        request,
        'nadadores/inicio.html',
        {'alumnos': alumnos, 'busqueda': busqueda}
    )


@login_required
def registrar_nadador(request):
    if request.method == 'POST':
        form = AlumnoForm(request.POST)
        if form.is_valid():
            alumno = form.save()
            messages.success(request, f'{alumno} quedó registrado.')
            return redirect('perfil_nadador', alumno_id=alumno.id)
    else:
        form = AlumnoForm()

    return render(request, 'nadadores/registrar.html', {'form': form})


@login_required
def perfil_nadador(request, alumno_id):
    alumno = get_object_or_404(Alumno, id=alumno_id)

    contexto = {
        'alumno': alumno,
        'total_asistencias': alumno.asistencias.count(),
        'tiempos': alumno.tiempos.order_by('-fecha')[:5],
        'evaluaciones': alumno.evaluaciones.order_by('-fecha')[:5],
        'incidentes': alumno.incidentes.order_by('-fecha')[:5],
        'form_tiempo': TiempoForm(
            initial={
                'prueba': '25 m libre',
                'fecha': timezone.localdate()
            }
        ),
    }

    return render(request, 'nadadores/perfil.html', contexto)


# ---------------- REGISTRO DE USUARIOS ----------------

def registrar_usuario(request):
    if request.method == 'POST':
        form = UserCreationForm(request.POST)

        if form.is_valid():
            usuario = form.save()
            messages.success(
                request,
                f'Se creó la cuenta {usuario.username}.'
            )
            return redirect('login')
    else:
        form = UserCreationForm()

    return render(
        request,
        'nadadores/registrar_usuario.html',
        {'form': form}
    )


# ---------------- FASE 6: PASAPORTE ----------------

@login_required
def qr_nadador(request, codigo):
    alumno = get_object_or_404(Alumno, codigo=codigo)
    ip = socket.gethostbyname(socket.gethostname())

    url = f"http://{ip}:8000{reverse('pasaporte', args=[alumno.codigo])}"

    imagen = qrcode.make(url)
    buffer = io.BytesIO()
    imagen.save(buffer, format='PNG')

    return HttpResponse(buffer.getvalue(), content_type='image/png')


def pasaporte(request, codigo):
    alumno = get_object_or_404(
        Alumno,
        codigo=codigo,
        activo=True
    )

    asistencias = alumno.asistencias.order_by('-fecha')

    contexto = {
        'alumno': alumno,
        'asistencias': asistencias[:10],
        'total': asistencias.count(),
        'ya_registrada': asistencias.filter(
            fecha=timezone.localdate()
        ).exists(),
    }

    return render(request, 'nadadores/pasaporte.html', contexto)


@login_required
@require_POST
def registrar_asistencia(request, codigo):
    alumno = get_object_or_404(
        Alumno,
        codigo=codigo,
        activo=True
    )

    asistencia, creada = Asistencia.objects.get_or_create(
        alumno=alumno,
        fecha=timezone.localdate(),
        defaults={'registrada_por': request.user.username},
    )

    if creada:
        messages.success(
            request,
            f'Asistencia de {alumno.nombre} registrada.'
        )
    else:
        messages.info(
            request,
            f'{alumno.nombre} ya tenía asistencia hoy.'
        )

    return redirect('pasaporte', codigo=alumno.codigo)


# ---------------- FASE 7: PANEL DEPORTIVO ----------------

@login_required
@require_POST
def registrar_tiempo(request, alumno_id):
    alumno = get_object_or_404(Alumno, id=alumno_id)
    form = TiempoForm(request.POST)

    if form.is_valid():
        tiempo = form.save(commit=False)
        tiempo.alumno = alumno
        tiempo.save()
        messages.success(request, 'Tiempo registrado.')
    else:
        messages.error(
            request,
            'Revisa los datos: el tiempo debe ser mayor que 0.'
        )

    return redirect('perfil_nadador', alumno_id=alumno.id)


@login_required
def panel(request):
    hoy = timezone.localdate()

    pruebas = Tiempo.objects.values_list(
        'prueba',
        flat=True
    ).distinct().order_by('prueba')

    prueba = request.GET.get('prueba') or '25 m libre'
    filas = []

    alumnos = Alumno.objects.filter(
        activo=True,
        tiempos__prueba=prueba
    ).distinct()

    for alumno in alumnos:
        marcas = alumno.tiempos.filter(
            prueba=prueba
        ).order_by('fecha')

        primero = marcas.first().segundos
        ultimo = marcas.last().segundos
        mejor = marcas.aggregate(
            Min('segundos')
        )['segundos__min']

        mejora = round(
            (primero - mejor) / primero * 100,
            1
        )

        filas.append({
            'alumno': alumno,
            'registros': marcas.count(),
            'primero': primero,
            'mejor': mejor,
            'ultimo': ultimo,
            'mejora': mejora,
        })

    filas.sort(key=lambda f: f['mejor'])

    mayor_mejora = max(
        [f['mejora'] for f in filas],
        default=0
    )

    for f in filas:
        f['ancho'] = (
            int(f['mejora'] / mayor_mejora * 100)
            if mayor_mejora else 0
        )

    promedio = round(
        sum(f['mejora'] for f in filas) / len(filas),
        1
    ) if filas else 0

    dias_mes = monthrange(hoy.year, hoy.month)[1]

    total_posibles = (
        Alumno.objects.filter(activo=True).count()
        * dias_mes
    )

    asistencias_mes = Asistencia.objects.filter(
        fecha__year=hoy.year,
        fecha__month=hoy.month
    ).count()

    asistencia_porcentaje = round(
        asistencias_mes / total_posibles * 100,
        1
    ) if total_posibles else 0

    contexto = {
        'pruebas': pruebas,
        'prueba': prueba,
        'filas': filas,
        'total_activos': Alumno.objects.filter(activo=True).count(),
        'asistencias_mes': asistencias_mes,
        'mejor_marca': filas[0] if filas else None,
        'promedio_mejora': promedio,
        'asistencia_porcentaje': asistencia_porcentaje,
    }

    return render(request, 'nadadores/panel.html', contexto)

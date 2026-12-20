from django.shortcuts import render
from .models import Proveedor, OrdenServicio

def index(request):
    return render(request, 'gestionRespuestosApp/index.html')

def proveedores_view(request):
    proveedores = Proveedor.objects.all()
    return render(request, 'gestionRespuestosApp/provedores.html', {'proveedores': proveedores})

def ordenes_view(request):
    ordenes = OrdenServicio.objects.all()
    return render(request, 'gestionRespuestosApp/ordenes.html', {'ordenes': ordenes})
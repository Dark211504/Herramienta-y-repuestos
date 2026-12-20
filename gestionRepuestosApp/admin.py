from django.contrib import admin
from .models import Proveedor, OrdenServicio

@admin.register(Proveedor)
class ProveedorAdmin(admin.ModelAdmin):
    list_display = ('razon_social', 'rut_empresa', 'contacto_nombre', 'rubro', 'activo')
    search_fields = ('razon_social', 'rut_empresa')
    list_filter = ('rubro', 'activo')

@admin.register(OrdenServicio)
class OrdenServicioAdmin(admin.ModelAdmin):
    list_display = ('numero_orden', 'tipo_servicio', 'fecha_ingreso', 'prioridad', 'estado', 'total_estimado')
    search_fields = ('numero_orden', 'descripcion_falla')
    list_filter = ('estado', 'prioridad', 'tipo_servicio')
from django.db import models

class Proveedor(models.Model):
    RUBROS = [
        ('Lubricantes', 'Lubricantes'),
        ('Frenos y suspensión', 'Frenos y suspensión'),
        ('Herramientas eléctricas', 'Herramientas eléctricas'),
        ('Tornillería', 'Tornillería'),
    ]

    razon_social = models.CharField(max_length=255)
    rut_empresa = models.CharField(max_length=20)
    contacto_nombre = models.CharField(max_length=150)
    correo = models.EmailField()
    telefono = models.CharField(max_length=30)
    direccion = models.CharField(max_length=255)
    sitio_web = models.URLField(blank=True, null=True)
    rubro = models.CharField(max_length=50, choices=RUBROS)
    plazo_entrega_dias = models.IntegerField()
    activo = models.BooleanField(default=True)

    def __str__(self):
        return f"{self.razon_social} ({self.rut_empresa})"


class OrdenServicio(models.Model):
    SERVICIOS = [
        ('Mantenimiento preventivo', 'Mantenimiento preventivo'),
        ('Reparación mayor', 'Reparación mayor'),
        ('Diagnóstico eléctrico', 'Diagnóstico eléctrico'),
        ('Alineación', 'Alineación'),
    ]

    ESTADOS = [
        ('Recibido', 'Recibido'),
        ('En proceso', 'En proceso'),
        ('En espera de repuestos', 'En espera de repuestos'),
        ('Finalizado', 'Finalizado'),
        ('Entregado', 'Entregado'),
    ]

    PRIORIDADES = [
        ('Baja', 'Baja'),
        ('Normal', 'Normal'),
        ('Urgente', 'Urgente'),
    ]

    numero_orden = models.CharField(max_length=20, unique=True)
    descripcion_falla = models.TextField()
    tipo_servicio = models.CharField(max_length=50, choices=SERVICIOS)
    fecha_ingreso = models.DateField()
    fecha_estimada_entrega = models.DateField()
    costo_mano_obra = models.DecimalField(max_digits=10, decimal_places=2)
    total_estimado = models.DecimalField(max_digits=10, decimal_places=2)
    estado = models.CharField(max_length=50, choices=ESTADOS)
    prioridad = models.CharField(max_length=20, choices=PRIORIDADES)
    observaciones_mecanico = models.TextField(blank=True, null=True)

    def __str__(self):
        return f"{self.numero_orden} - {self.tipo_servicio}"
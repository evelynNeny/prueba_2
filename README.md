S1 - Implementación de infraestructura reproducible con Bicep

Estudiante: Evelyn Valencia

Asignatura: Infraestructura como Código

1. Descripción del proyecto

El proyecto consiste en implementar una solución de infraestructura como código mediante Azure Bicep para la empresa Comercial Andina.

Se implementó una cuenta de Azure Storage con un contenedor privado y la funcionalidad Soft Delete para permitir la recuperación de blobs eliminados accidentalmente.

Se utilizó una única plantilla Bicep reutilizable para los entornos de desarrollo y pruebas.

2. Configuración inicial
Entorno	Periodo de retención
Dev	7 días
Test	14 días

Ambos entornos cuentan con Soft Delete habilitado y un contenedor privado.

3. Solicitud de cambio

La empresa solicitó aumentar el periodo de retención del entorno test de 14 a 30 días, manteniendo sin modificaciones el entorno dev.

4. Configuración final
Entorno	Retención inicial	Retención final
Dev	7 días	7 días
Test	14 días	30 días
5. Validaciones realizadas

Se realizaron las siguientes actividades:

Compilación de la plantilla Bicep.
Ejecución del linter.
Generación de Snapshots iniciales.
Comparación del Snapshot de test antes de actualizar su referencia.
Validación de dev para comprobar que no existieron modificaciones.
Actualización exclusiva del Snapshot de test.
Validación final de ambos entornos.
6. Resultados

Se comprobó que el entorno test cambió correctamente a 30 días de retención y que el entorno dev conservó sus 7 días originales.

No se identificaron modificaciones inesperadas en los recursos representados por los Snapshots.

Las validaciones se realizaron localmente, sin necesidad de desplegar recursos en Azure.

7. Historial de Git

Commit 1: Implementación inicial de Soft Delete para dev y test.

Commit 2: Actualización de retención de test de 14 a 30 días.

8. Video de demostración

[Agregar aquí el enlace al video de demostración de máximo un minuto]

9. Documentación oficial
https://learn.microsoft.com/es-es/azure/templates/microsoft.storage/storageaccounts/blobservices
https://learn.microsoft.com/es-es/azure/templates/microsoft.storage/storageaccounts/blobservices/containers
https://learn.microsoft.com/es-es/azure/azure-resource-manager/bicep/snapshots
https://learn.microsoft.com/es-es/azure/azure-resource-manager/bicep/deploy-what-if
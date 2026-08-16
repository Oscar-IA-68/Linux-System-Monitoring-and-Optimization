#!/bin/bash

# Registra la fecha y hora actual de ejecución del script
echo "Fecha: $(date)" >> /var/log/monitoreo_sistema.log

# Agrega un encabezado para la sección de uso de CPU
echo "Uso de CPU:" >> /var/log/monitoreo_sistema.log

# Obtiene información del uso de CPU utilizando top en modo batch
# y filtra únicamente la línea relacionada con el procesador
top -b -n1 | grep "Cpu(s)" >> /var/log/monitoreo_sistema.log

# Agrega un encabezado para la sección de memoria
echo "Uso de Memoria:" >> /var/log/monitoreo_sistema.log

# Muestra el uso de memoria RAM y swap en formato legible
free -h >> /var/log/monitoreo_sistema.log

# Agrega un encabezado para la sección de almacenamiento
echo "Espacio en Disco:" >> /var/log/monitoreo_sistema.log

# Muestra el uso de las particiones del sistema en formato legible
df -h >> /var/log/monitoreo_sistema.log

# Agrega una línea separadora entre cada ejecución del script
echo "-----------------------------" >> /var/log/monitoreo_sistema.log

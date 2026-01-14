# Comandos Útiles - ChirpStack

## Gestión de Servicios

### Iniciar todos los servicios
```bash
docker compose up -d
```

### Detener todos los servicios
```bash
docker compose down
```

### Reiniciar un servicio específico
```bash
docker compose restart chirpstack
docker compose restart chirpstack-gateway-bridge
```

### Ver el estado de los servicios
```bash
docker compose ps
```

## Logs y Diagnóstico

### Ver logs de todos los servicios
```bash
docker compose logs -f
```

### Ver logs de un servicio específico
```bash
docker compose logs -f chirpstack
docker compose logs -f chirpstack-gateway-bridge
docker compose logs -f postgres
docker compose logs -f redis
docker compose logs -f mosquitto
```

### Ver las últimas N líneas de logs
```bash
docker compose logs --tail=50 chirpstack
```

### Ver logs desde un tiempo específico
```bash
docker compose logs --since=10m chirpstack
```

## Base de Datos

### Acceder a PostgreSQL
```bash
docker exec -it chirpstack-postgres psql -U chirpstack -d chirpstack
```

### Backup de la base de datos
```bash
docker exec chirpstack-postgres pg_dump -U chirpstack chirpstack > backup_$(date +%Y%m%d_%H%M%S).sql
```

### Restaurar backup
```bash
docker exec -i chirpstack-postgres psql -U chirpstack -d chirpstack < backup.sql
```

## Redis

### Acceder a Redis CLI
```bash
docker exec -it chirpstack-redis redis-cli
```

### Ver todas las claves en Redis
```bash
docker exec -it chirpstack-redis redis-cli KEYS '*'
```

## MQTT (Mosquitto)

### Suscribirse a todos los tópicos
```bash
docker exec -it chirpstack-mosquitto mosquitto_sub -t '#' -v
```

### Suscribirse a eventos de aplicación
```bash
docker exec -it chirpstack-mosquitto mosquitto_sub -t 'application/+/device/+/event/+' -v
```

### Publicar mensaje de prueba
```bash
docker exec -it chirpstack-mosquitto mosquitto_pub -t 'test/topic' -m 'Hello ChirpStack'
```

## Mantenimiento

### Eliminar todos los servicios y volúmenes (⚠️ CUIDADO: Elimina todos los datos)
```bash
docker compose down -v
```

### Ver uso de espacio de los volúmenes
```bash
docker system df -v
```

### Limpiar imágenes y contenedores no utilizados
```bash
docker system prune -a
```

### Actualizar las imágenes a la última versión
```bash
docker compose pull
docker compose up -d
```

## Monitoreo de Recursos

### Ver uso de recursos de los contenedores
```bash
docker stats
```

### Ver uso de CPU y memoria de un contenedor específico
```bash
docker stats chirpstack
```

## Red

### Verificar la conectividad entre contenedores
```bash
docker exec chirpstack ping -c 3 postgres
docker exec chirpstack ping -c 3 redis
docker exec chirpstack ping -c 3 mosquitto
```

### Inspeccionar la red de ChirpStack
```bash
docker network inspect ubu-chirpstack_chirpstack-network
```

## Troubleshooting

### El servicio no inicia correctamente
```bash
# Ver logs detallados
docker compose logs chirpstack

# Verificar el estado del contenedor
docker compose ps

# Verificar la salud de PostgreSQL y Redis
docker inspect chirpstack-postgres | grep -A 10 "Health"
docker inspect chirpstack-redis | grep -A 10 "Health"
```

### Error de conexión a la base de datos
```bash
# Verificar que PostgreSQL esté saludable
docker exec chirpstack-postgres pg_isready -U chirpstack

# Ver logs de PostgreSQL
docker compose logs postgres
```

### Problemas con MQTT
```bash
# Verificar que Mosquitto esté corriendo
docker exec chirpstack-mosquitto ps aux | grep mosquitto

# Probar conexión MQTT
docker exec -it chirpstack-mosquitto mosquitto_sub -t '$SYS/#' -v
```

## Scripts Útiles

### Script de inicio rápido
```bash
./start.sh
```

### Reinicio completo (reconstruye todo desde cero)
```bash
docker compose down -v
docker compose up -d
```

## Información de Acceso

- **Web UI**: http://localhost:8080
  - Usuario: `admin`
  - Contraseña: `admin`

- **Gateway Bridge (UDP)**: Puerto 1700
- **MQTT Broker**: Puerto 1883
- **MQTT WebSocket**: Puerto 9001
- **PostgreSQL**: Puerto 5432 (solo interno)
- **Redis**: Puerto 6379 (solo interno)

# ubu-chirpstack

Servidor de captura de paquetes LoRaWAN usando ChirpStack.

## Descripción

Este proyecto proporciona una instalación completa de ChirpStack usando Docker Compose, incluyendo todos los servicios necesarios:

- **ChirpStack Application Server**: Servidor principal para gestión de dispositivos LoRaWAN
- **ChirpStack Gateway Bridge**: Bridge para conectar gateways LoRaWAN
- **PostgreSQL**: Base de datos para almacenamiento persistente
- **Redis**: Cache y message broker
- **Mosquitto**: MQTT broker para comunicación entre servicios

## Requisitos

- Docker (versión 20.10 o superior)
- Docker Compose (versión 2.0 o superior)

## Instalación y Uso

### 1. Clonar el repositorio

```bash
git clone https://github.com/dmurillog/ubu-chirpstack.git
cd ubu-chirpstack
```

### 2. Configuración (Opcional)

Edita el archivo `.env` para cambiar las credenciales predeterminadas:

```bash
nano .env
```

**Importante**: Cambia el `CHIRPSTACK_API_SECRET` en producción.

### 3. Iniciar los servicios

```bash
docker-compose up -d
```

### 4. Verificar el estado

```bash
docker-compose ps
```

### 5. Acceder a ChirpStack

Abre tu navegador y accede a:

```
http://localhost:8080
```

**Credenciales por defecto:**
- Usuario: `admin`
- Contraseña: `admin`

⚠️ **Cambia la contraseña después del primer inicio de sesión**

## Puertos expuestos

| Servicio | Puerto | Protocolo | Descripción |
|----------|--------|-----------|-------------|
| ChirpStack Web UI | 8080 | HTTP | Interfaz web de administración |
| Gateway Bridge | 1700 | UDP | Recepción de paquetes del gateway |
| Mosquitto MQTT | 1883 | TCP | MQTT broker |
| Mosquitto WebSocket | 9001 | TCP | MQTT sobre WebSocket |

## Configuración de Gateway

Para conectar tu gateway LoRaWAN:

1. Configura el gateway para enviar paquetes a la IP del servidor en el puerto **1700 (UDP)**
2. Usa el protocolo **Semtech UDP**
3. Añade el gateway en la interfaz web de ChirpStack

## Comandos útiles

### Ver logs
```bash
# Todos los servicios
docker-compose logs -f

# Un servicio específico
docker-compose logs -f chirpstack
```

### Detener servicios
```bash
docker-compose down
```

### Detener y eliminar volúmenes (⚠️ elimina todos los datos)
```bash
docker-compose down -v
```

### Reiniciar un servicio
```bash
docker-compose restart chirpstack
```

### Actualizar imágenes
```bash
docker-compose pull
docker-compose up -d
```

## Estructura del proyecto

```
ubu-chirpstack/
├── docker-compose.yml                          # Configuración de Docker Compose
├── .env                                        # Variables de entorno
├── configuration/
│   ├── chirpstack/
│   │   └── chirpstack.toml                    # Configuración de ChirpStack
│   ├── chirpstack-gateway-bridge/
│   │   └── chirpstack-gateway-bridge.toml     # Configuración del Gateway Bridge
│   └── mosquitto/
│       └── mosquitto.conf                      # Configuración de Mosquitto
└── README.md
```

## Solución de problemas

### Los servicios no inician

```bash
# Verificar logs
docker-compose logs

# Verificar que los puertos no estén en uso
sudo netstat -tulpn | grep -E '8080|1700|1883'
```

### Resetear la base de datos

```bash
docker-compose down -v
docker-compose up -d
```

### Error de conexión a PostgreSQL

Espera unos segundos después de iniciar los servicios. PostgreSQL necesita tiempo para inicializarse.

## Seguridad

Para uso en producción:

1. Cambia `CHIRPSTACK_API_SECRET` en `.env`
2. Cambia la contraseña de PostgreSQL
3. Configura autenticación en Mosquitto
4. Usa HTTPS con un proxy inverso (nginx/traefik)
5. Configura un firewall para limitar acceso a los puertos

## Documentación oficial

- [ChirpStack Documentation](https://www.chirpstack.io/docs/)
- [ChirpStack Gateway Bridge](https://www.chirpstack.io/gateway-bridge/)
- [LoRaWAN Specification](https://lora-alliance.org/resource_hub/lorawan-specification-v1-1/)

## Licencia

Este proyecto está bajo la licencia MIT.

## Contribuciones

Las contribuciones son bienvenidas. Por favor, abre un issue o pull request.

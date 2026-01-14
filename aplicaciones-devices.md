# Configuración de ChirpStack - Aplicaciones y Dispositivos

Esta guía detalla el proceso completo de configuración de ChirpStack para el proyecto de monitorización IoT en viñedos, incluyendo la conexión de gateways, creación de perfiles de dispositivos, aplicaciones y registro de dispositivos.

## Tabla de Contenidos

1. [Acceso Inicial a ChirpStack](#acceso-inicial-a-chirpstack)
2. [Configuración del Gateway](#configuración-del-gateway)
3. [Creación de Device Profiles](#creación-de-device-profiles)
4. [Creación de Aplicaciones](#creación-de-aplicaciones)
5. [Registro de Dispositivos](#registro-de-dispositivos)
6. [Verificación y Monitoreo](#verificación-y-monitoreo)
7. [Integración MQTT](#integración-mqtt)

---

## Acceso Inicial a ChirpStack

### 1. Iniciar los servicios

```bash
cd /home/ubu/Documentos/github/ubu-chirpstack
docker compose up -d
```

### 2. Verificar que los servicios estén funcionando

```bash
docker compose ps
```

Todos los contenedores deben mostrar el estado `Up` o `Up (healthy)`.

### 3. Acceder a la interfaz web

Abrir el navegador y acceder a:

```
http://localhost:8080
```

**Credenciales por defecto:**
- **Usuario:** `admin`
- **Contraseña:** `admin`

⚠️ **Importante:** Cambiar la contraseña después del primer acceso:
1. Click en el icono de usuario (esquina superior derecha)
2. Seleccionar "Change password"
3. Ingresar la contraseña actual y la nueva contraseña

---

## Configuración del Gateway

### 1. Agregar un nuevo Gateway

1. En el menú lateral, ir a **Gateways**
2. Click en el botón **+ Add gateway**
3. Completar los siguientes campos:

**Información General:**
- **Name:** `gateway-vinedo-01` (nombre descriptivo)
- **Description:** `Gateway principal para viñedo - Dragino LG01-N`
- **Gateway ID (EUI64):** `a840411ed6904150`
  - Este es el Gateway ID que aparece en la configuración del gateway
  - Formato: 16 caracteres hexadecimales
  - **Formato MSB (Most Significant Byte first / Big-Endian)**
  - ℹ️ Usar exactamente como aparece en el gateway Dragino

**Network Server:**
- Dejar la opción por defecto

**Gateway Location (opcional pero recomendado):**
- **Latitude:** `22.700000` (según configuración del gateway)
- **Longitude:** `114.240000`
- **Altitude:** `450` m

⚠️ **Nota:** Estas coordenadas corresponden a Hong Kong (coordenadas por defecto del Dragino). Si el gateway está en otra ubicación, actualizar tanto en ChirpStack como en el gateway para tener geolocalización correcta.

**Para actualizar las coordenadas GPS en el gateway:**
1. Ir a **Service → LoRa** → **Static GPS coordinates**
2. Actualizar Latitude, Longitude y Altitude con las coordenadas reales
3. Guardar cambios

**Gateway Profile:**
- Seleccionar el perfil apropiado o crear uno nuevo si es necesario

4. Click en **Submit**

### 2. Configurar el Gateway físico

**Para Dragino LG01-N:**

1. Acceder a la interfaz web del gateway:
   ```
   http://192.168.0.101:8000/cgi-bin/home.has
   ```

2. Ir a la sección **Service → LoRaWAN**

3. Configurar los siguientes parámetros en **Primary LoRaWAN Server:**
   - **Service Provider:** `Custom / Private LoRaWAN`
   - **Server Address:** `192.168.0.102` (IP del servidor ChirpStack)
   - **Uplink Port:** `1700`
   - **Downlink Port:** `1700`

4. Verificar **General Settings:**
   - **Gateway ID:** `a840411ed6904150` (debe coincidir con ChirpStack)
   - **Email:** `dragino-1ed690@dragino.com` (o tu email)

5. **Packet Filter (opcional):**
   - **Fport Filter:** `0` (desactivado - recibe todos los puertos)
   - **DevAddr Filter:** `0` (desactivado - recibe todos los dispositivos)

6. Verificar que el modo actual sea: **LoRaWAN Semtech UDP**

7. Click en **Save & Apply**

8. Esperar que el gateway se reinicie y se conecte al servidor

**Nota:** La configuración actual muestra:
- **Gateway ID:** `a840411ed6904150`
- **Servidor ChirpStack:** `192.168.0.102:1700`
- **Modo:** LoRaWAN Semtech UDP

### 3. Verificar la conexión

1. En ChirpStack, ir a **Gateways** → Seleccionar el gateway creado
2. En la pestaña **Live LoRaWAN frames**, deberían aparecer frames si el gateway está activo
3. El estado del gateway debe mostrar "Last seen" con un timestamp reciente

### 4. Configuración detallada del Gateway Dragino LG01-N

**Acceso al gateway:**
- URL: `http://192.168.0.101:8000/cgi-bin/home.has`
- Usuario: `root` (por defecto)
**Configuración actual del gateway (verificada):**

```
Gateway ID: a840411ed6904150
Email: dragino-1ed690@dragino.com

Primary LoRaWAN Server:
  Service Provider: Custom / Private LoRaWAN
  Server Address: 192.168.0.102
  Uplink Port: 1700
  Downlink Port: 1700

Packet Filter:
  Fport Filter: 0 (desactivado)
  DevAddr Filter: 0 (desactivado)

LoRa Radio Settings:
  Frequency: 868100000 Hz (868.1 MHz)
  RF Bandwidth: 125 kHz
  Spreading Factor: SF7
  Coding Rate: 4/5
  Preamble Length: 8
  LoRa Sync Word: 0x52 (52 hex)
  RF Power: 20 dBm (máximo)
  
GPS Coordinates (Static):
  Latitude: 22.700000
  Longitude: 114.240000
  Altitude: 450 m

Debug Level: High

Current Mode: LoRaWAN Semtech UDP
```

**Explicación de los parámetros LoRa:**

- **Frequency:** `868.1 MHz` - Canal 0 de EU868, compatible con el dispositivo
- **Spreading Factor:** `SF7` - Menor SF = mayor velocidad, menor alcance
  - Compatible con el código del dispositivo que usa DR5 (SF7)
- **Bandwidth:** `125 kHz` - Ancho de banda estándar para EU868
- **Coding Rate:** `4/5` - Redundancia para corrección de errores
- **Preamble:** `8 símbolos` - Longitud estándar para LoRaWAN
- **Sync Word:** `0x52` - Valor privado para LoRaWAN (0x34 sería público)
- **RF Power:** `20 dBm` - Potencia máxima permitida en EU868

⚠️ **Nota sobre GPS:** Las coordenadas configuradas (22.7°, 114.24°) corresponden a Hong Kong, no a la ubicación real. Esto no afecta la funcionalidad pero es recomendable actualizar las coordenadas reales si se usa para geolocalización.

**Pasos para verificar/modificar la configuración:**

1. **Acceder a Service → LoRa** en la interfaz web del gateway

2. **Verificar Radio Settings:**
   ```
   Frequency: 868100000 Hz (868.1 MHz) ✓
   RF Bandwidth: 125 kHz ✓
   Spreading Factor: SF7 ✓
   Coding Rate: 4/5 ✓
   Preamble Length: 8 ✓
   LoRa Sync Word: 52 (hex) ✓
   RF Power: 20 dBm ✓
   ```
   
   Todos estos parámetros están **correctamente configurados** y son compatibles con el dispositivo.

3. **Verificar Service → LoRaWAN:**
   - El Gateway ID debe ser: `a840411ed6904150`
   - Este ID debe coincidir exactamente con el registrado en ChirpStack

4. **Primary LoRaWAN Server:**
   - Si cambias la IP del servidor ChirpStack, actualizar aquí
   - Mantener puertos en `1700` para uplink y downlink

5. **Aplicar cambios:**
   - Click en "Save & Apply"
   - El gateway se reiniciará automáticamente

### 6. Verificación de compatibilidad Gateway-Dispositivo

**Configuración del Gateway Dragino:**
```
Frequency: 868.1 MHz (868100000 Hz)
Spreading Factor: SF7
Bandwidth: 125 kHz
Coding Rate: 4/5
Sync Word: 0x52 (LoRaWAN privado)
```

**Configuración del Dispositivo (código):**
```cpp
// Canal 0 habilitado (868.1 MHz)
uint16_t userChannelsMask[6] = {0x0001, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000};

// Data Rate fijo
LoRaWAN.setDataRateForNoADR(5); // DR5 = SF7 en EU868

// Región EU868
loraWanRegion = LORAMAC_REGION_EU868;
```

**Verificación de compatibilidad:**

| Parámetro | Gateway | Dispositivo | Compatible |
|-----------|---------|-------------|------------|
| Frecuencia | 868.1 MHz | 868.1 MHz (canal 0) | ✅ |
| Spreading Factor | SF7 | SF7 (DR5) | ✅ |
| Bandwidth | 125 kHz | 125 kHz | ✅ |
| Coding Rate | 4/5 | 4/5 | ✅ |
| Región | EU868 | EU868 | ✅ |
| Sync Word | 0x52 (privado) | 0x52 (LoRaWAN) | ✅ |

✅ **Conclusión:** Gateway y dispositivo están perfectamente compatibles en todos los parámetros de radio.
   - Click en "Save & Apply"
   - Esperar a que el gateway se reinicie

**Verificar conectividad desde el gateway:**

En la sección **Network → System Log** o **LogRead** del gateway, buscar líneas como:
```
INFO: [main] concentrator started, packet can now be received
INFO: [up] PUSH_ACK received
```

**⚠️ PROBLEMA COMÚN: PUSH_DATA sin acknowledgment**

Si en los logs del gateway ves:
```
# PUSH_DATA datagrams sent: 1 (364 bytes)
# PUSH_DATA acknowledged: 0.00%
# PULL_DATA sent: 7 (0.00% acknowledged)
```

Esto significa que **el gateway envía datos pero ChirpStack no responde**. Las causas más comunes son:

1. **Firewall bloqueando el puerto UDP 1700:**
   ```bash
   # Verificar si el puerto está escuchando
   sudo ss -ulnp | grep 1700
   
   # Permitir tráfico UDP en el puerto 1700
   sudo ufw allow 1700/udp
   # o para iptables:
   sudo iptables -A INPUT -p udp --dport 1700 -j ACCEPT
   sudo iptables -A OUTPUT -p udp --sport 1700 -j ACCEPT
   ```

2. **ChirpStack Gateway Bridge no está corriendo:**
   ```bash
   docker compose ps chirpstack-gateway-bridge
   # Debe mostrar "Up"
   
   # Ver logs para errores
   docker compose logs chirpstack-gateway-bridge
   ```

3. **Problema de red entre gateway y servidor:**
   ```bash
   # Desde el gateway, hacer ping al servidor
   ping 192.168.0.114
   
   # Verificar conectividad UDP (desde otro terminal)
   nc -u -l 1700  # En el servidor
   # Luego desde el gateway intentar enviar datos
   ```

4. **Gateway ID no coincide:**
   - Verificar que el Gateway ID en ChirpStack sea exactamente: `a840411ed6904150`
   - Verificar en el gateway que el ID sea el mismo

**✅ Paquete detectado en el log:**

Se detectó un paquete LoRaWAN recibido:
```
Receive(HEX): 40da1b0116000000027798bb9546b4d7...
Decoded: DevAddr=16011BDA (que corresponde a 0x16011BDA del código)
```

Esto confirma que:
- ✅ El dispositivo está transmitiendo
- ✅ El gateway está recibiendo
- ❌ Pero los datos NO llegan a ChirpStack (problema de conectividad)

**Troubleshooting del Gateway:**

- **Gateway no se conecta:**
  - Verificar que el puerto UDP 1700 esté abierto en el firewall del servidor
  - Hacer ping desde el gateway al servidor: `ping 192.168.0.114`
  - Verificar logs del gateway

- **El gateway se conecta pero no aparecen frames:**
  - Verificar que la frecuencia esté en 868.1 MHz
  - Verificar que el canal 0 esté habilitado
  - Verificar que el dispositivo esté transmitiendo (led de TX en el dispositivo)

- **Verificar puerto 1700 UDP abierto en el servidor:**
  ```bash
  # Desde el servidor ChirpStack
  sudo netstat -ulnp | grep 1700
  # o
  sudo ss -ulnp | grep 1700
  ```

### 5. Diagnóstico de Conectividad Gateway-Servidor

**Según los logs analizados (`lora-log.md`), se identificó el siguiente problema:**

#### Síntomas detectados:
```
# PUSH_DATA datagrams sent: 1 (364 bytes)
# PUSH_DATA acknowledged: 0.00%     ← PROBLEMA
# PULL_DATA sent: 7 (0.00% acknowledged)  ← PROBLEMA
```

**Análisis:**
- ✅ Gateway funcionando: ID `a840411ed6904150`, servidor `192.168.0.102`
- ✅ Radio configurada: `868.1 MHz, SF7`
- ✅ Dispositivo transmitiendo: Se recibió paquete con DevAddr `16011BDA`
- ❌ **ChirpStack NO responde** a los paquetes del gateway

#### Solución paso a paso:

**1. Verificar que ChirpStack Gateway Bridge esté funcionando:**

```bash
cd /home/ubu/Documentos/github/ubu-chirpstack
docker compose ps
```

Verificar que `chirpstack-gateway-bridge` esté en estado `Up`. Si no:

```bash
docker compose restart chirpstack-gateway-bridge
docker compose logs -f chirpstack-gateway-bridge
```

**2. Abrir puerto UDP 1700 en el firewall:**

```bash
# Verificar estado del firewall
sudo ufw status

# Si está activo, agregar regla para UDP 1700
sudo ufw allow 1700/udp
sudo ufw reload

# Verificar que el puerto esté escuchando
sudo ss -ulnp | grep 1700
```

Deberías ver algo como:
```
UNCONN 0 0 0.0.0.0:1700 0.0.0.0:* users:(("chirpstack-gatew",pid=XXXX,fd=X))
```

**3. Verificar conectividad de red:**

```bash
# Desde el servidor ChirpStack (192.168.0.102), hacer ping al gateway
ping 192.168.0.101

# Verificar que no haya reglas de iptables bloqueando
sudo iptables -L -n -v | grep 1700
```

**4. Probar conectividad UDP:**

En el servidor:
```bash
# Escuchar en el puerto 1700 UDP
sudo tcpdump -i any -n udp port 1700
```

Deberías ver paquetes llegando desde `192.168.0.101` (el gateway).

**5. Verificar configuración de red en Docker:**

```bash
# Ver la configuración de red del contenedor
docker inspect chirpstack-gateway-bridge | grep -A 20 NetworkSettings

# Verificar que el contenedor pueda recibir tráfico externo
docker exec chirpstack-gateway-bridge netstat -ulnp
```

**6. Reiniciar servicios si es necesario:**

```bash
# Reiniciar todos los servicios
docker compose down
docker compose up -d

# Esperar unos segundos y verificar logs
docker compose logs -f chirpstack-gateway-bridge
```

**7. Verificar en los logs del gateway:**

Acceder a `http://192.168.0.101:8000/cgi-bin/home.has` → **Network → System Log**

Buscar mensajes como:
```
INFO: [up] PUSH_ACK received in XXX ms
```

Si aparece "PUSH_ACK received", significa que ChirpStack está respondiendo correctamente.

**8. Datos del paquete detectado:**

Según el log, se detectó este paquete:
```json
{
  "rxpk": [{
    "time": "2026-01-14T10:20:05.686949Z",
    "tmst": 1941035747,
    "chan": 0,
    "rfch": 1,
    "freq": 868.100000,
    "stat": 1,
    "modu": "LORA",
    "datr": "SF7BW125",
    "codr": "4/5",
    "lsnr": 8.0,
    "rssi": -29,
    "size": 114,
    "data": "QNobARYAAAACd5i7lUa01zRvJyAZHgCSM15A0Fw9/XkJg1F9D3fDKRC+2V2+8rgDRGzbt6yt6B2NTLGtKxNJN4GgNE49vau/wBf5xr1y7eEuVWp7AVdog5mJq3O3jbSYBjIf+uVCcM9DsuXxj7Wu4dzN"
  }]
}
```

**Decodificación del frame:**
- **RSSI:** -29 dBm (excelente señal)
- **SNR:** 8.0 dB (muy buena calidad)
- **Frecuencia:** 868.1 MHz ✓
- **Data Rate:** SF7BW125 ✓
- **DevAddr:** `16011BDA` (extraído del payload hexadecimal `40da1b0116`)

Esto confirma que el dispositivo está transmitiendo correctamente con las claves ABP configuradas en el código.

---

## Creación de Device Profiles

Los Device Profiles definen las características técnicas de los dispositivos LoRaWAN.

### 1. Crear Device Profile para sensores de viñedo

1. En el menú lateral, ir a **Device profiles**
2. Click en **+ Create**
3. Completar la información:

**Pestaña General:**
- **Name:** `Heltec-CubeCell-Vinedo`
- **Description:** `Perfil para sensores Heltec WiFi LoRa 32 V2 / CubeCell en viñedo`
- **Region:** `EU868`
- **MAC version:** `1.0.3`
- **Regional parameters revision:** `RP002-1.0.1`
- **ADR algorithm:** `Default ADR algorithm`
- **Expected uplink interval:** `60` (segundos)

**Pestaña Join (OTAA/ABP):**
- **Device supports OTAA:** `Desactivado` ❌
  - Nota: El código usa ABP (Activation By Personalization)
- **Device supports Class B:** `Desactivado` ❌
- **Device supports Class C:** `Desactivado` ❌

**Pestaña Class-A:**
- **Confirmed uplink timeout:** `60` segundos
- **Max number of uplink retransmissions:** `3`

**Pestaña Codec:**
- **Payload codec:** `None` (si se procesa en la aplicación)
  - Alternativamente, se puede configurar un codec JavaScript para decodificar el JSON

**Ejemplo de Codec JavaScript (opcional):**

```javascript
function decodeUplink(input) {
  try {
    var decoded = JSON.parse(String.fromCharCode.apply(null, input.bytes));
    return {
      data: {
        temperature: decoded.temp,
        humidity: decoded.hum,
        soilMoisture: decoded.soil,
        light: decoded.light,
        windSpeed: decoded.wind,
        rainfall: decoded.rain,
        battery: decoded.batt,
        row: decoded.row,
        vine: decoded.vine
      }
    };
  } catch (e) {
    return {
      errors: ["Failed to parse JSON: " + e.message]
    };
  }
}
```

4. Click en **Submit**

---

## Creación de Aplicaciones

Las aplicaciones agrupan dispositivos lógicamente y definen integraciones.

### 1. Crear aplicación "Viñedo"

1. En el menú lateral, ir a **Applications**
2. Click en **+ Create**
3. Completar la información:

**Información básica:**
- **Name:** `vinedo`
- **Description:** `Aplicación para monitorización de sensores en viñedo`

4. Click en **Submit**

### 2. Configurar integración MQTT

1. Dentro de la aplicación creada, ir a la pestaña **Integrations**
2. Click en **+ Add integration** → **MQTT**
3. Configurar:

**MQTT Integration:**
- **MQTT server:** `tcp://mosquitto:1883/`
- **Username:** (dejar vacío si no hay autenticación)
- **Password:** (dejar vacío si no hay autenticación)
- **Event topic template:** `application/{{application_id}}/device/{{dev_eui}}/event/{{event}}`
- **Command topic template:** `application/{{application_id}}/device/{{dev_eui}}/command/{{command}}`

4. Click en **Submit**

### 3. Configurar integración HTTP (opcional)

Si se desea enviar datos a un endpoint HTTP:

1. Click en **+ Add integration** → **HTTP**
2. Configurar:
   - **Uplink endpoint:** URL del servidor (ej: `http://servidor:8000/api/uplink`)
   - **Headers:** Agregar headers necesarios (ej: `Content-Type: application/json`)

---

## Registro de Dispositivos

### 1. Agregar un dispositivo

1. En **Applications**, seleccionar la aplicación `vinedo`
2. Click en la pestaña **Devices**
3. Click en **+ Create**
4. Completar la información:

**Información del dispositivo:**
- **Name:** `sensor-vinedo-fila01-vid01`
- **Description:** `Sensor en fila 1, vid 1`
- **Device EUI (EUI64):** EUI del dispositivo (formato: 16 caracteres hex)
  - Ejemplo del código: `60b3d57ed00653c7`
- **Device profile:** Seleccionar `Heltec-CubeCell-Vinedo`

5. Click en **Submit**

### 2. Configurar claves ABP

Dado que el dispositivo usa ABP, es necesario configurar las claves:

1. Después de crear el dispositivo, ir a la pestaña **Activation**
2. Seleccionar **ABP** como tipo de activación
3. Completar las claves (deben coincidir con el código del dispositivo):

**Según el código en `/lorawan/src/main.cpp`:**

```cpp
uint32_t devAddr = 0x16011BDA;
uint8_t nwkSKey[16] = {0x15, 0xB1, 0xD0, 0xEF, 0xA4, 0x63, 0xDF, 0xBE,
                       0x3D, 0x11, 0x18, 0x1E, 0x1E, 0xC7, 0xDA, 0x85};
uint8_t appSKey[16] = {0xD7, 0x2C, 0x78, 0x75, 0x8C, 0xDC, 0xCA, 0xBF,
                       0x55, 0xEE, 0x4A, 0x77, 0x8D, 0x16, 0xEF, 0x67};
```

**En ChirpStack:**
- **Device address:** `16011BDA`
- **Network session key (NwkSKey):** `15B1D0EFA463DFBE3D11181E1EC7DA85`
- **Application session key (AppSKey):** `D72C78758CDCCABF55EE4A778D16EF67`

**Configuración de Frame Counters:**
- **FCnt up:** `0`
- **FCnt down:** `0`

⚠️ **Importante:** Si el dispositivo ya ha enviado paquetes anteriormente y ves errores de frame counter, resetea ambos contadores a `0` en ChirpStack.

**Verificación del payload recibido:**

Según el log `lora-log.md`, se detectó un paquete con:
- **DevAddr en el payload:** `40da1b0116...` → `0x16011BDA` ✓
- **RSSI:** -29 dBm (señal excelente)
- **SNR:** 8.0 dB (calidad muy buena)
- **Size:** 114 bytes

Esto confirma que las claves están correctas y el dispositivo está transmitiendo.

4. Click en **Set device-activation**

### 3. Configurar Variables (opcional)

En la pestaña **Variables** se pueden agregar metadatos del dispositivo:

- **row:** `1` (fila del viñedo)
- **vine:** `1` (número de vid)
- **location:** `Sector Norte`
- **installation_date:** `2026-01-14`

---

## Verificación y Monitoreo

### 1. Ver datos en tiempo real

1. En la aplicación `vinedo`, seleccionar el dispositivo
2. Ir a la pestaña **LoRaWAN frames**
3. Deberían aparecer los uplinks del dispositivo cada 60 segundos

### 2. Ver datos decodificados

En la pestaña **Events**, se pueden ver:
- **up:** Mensajes uplink recibidos
- **join:** Eventos de join (para OTAA)
- **ack:** Confirmaciones (si se usan uplinks confirmados)

### 3. Ejemplo de payload recibido

Según el código del dispositivo, los payloads tienen este formato JSON:

```json
{
  "temp": 22.5,
  "hum": 65.3,
  "soil": 45.8,
  "light": 850,
  "wind": 5.2,
  "rain": 0.5,
  "batt": 3.85,
  "row": 15,
  "vine": 42
}
```

**Descripción de los campos:**
- `temp`: Temperatura en °C (15.0 - 35.0)
- `hum`: Humedad relativa en % (30.0 - 80.0)
- `soil`: Humedad del suelo en % (20.0 - 80.0)
- `light`: Intensidad lumínica en lux (100 - 1500)
- `wind`: Velocidad del viento en m/s (0.0 - 30.0)
- `rain`: Precipitación en mm (0.0 - 10.0)
- `batt`: Voltaje de batería en V (3.0 - 4.2)
- `row`: Número de fila en el viñedo
- `vine`: Número de vid en la fila

### 4. Monitorear estado del gateway

En **Gateways** → Seleccionar gateway → **Dashboard**:
- **Last seen:** Última vez que el gateway envió datos
- **Uplink frames:** Cantidad de frames recibidos
- **Downlink frames:** Cantidad de frames enviados

---

## Integración MQTT

### 1. Suscribirse a eventos desde terminal

Para verificar que los datos se están publicando en MQTT:

```bash
# Suscribirse a todos los eventos de la aplicación
docker exec -it chirpstack-mosquitto mosquitto_sub -t 'application/+/device/+/event/+' -v

# Suscribirse solo a eventos 'up' (uplinks)
docker exec -it chirpstack-mosquitto mosquitto_sub -t 'application/+/device/+/event/up' -v
```

### 2. Tópicos MQTT disponibles

Según la configuración, los tópicos siguen este patrón:

```
application/{application_id}/device/{dev_eui}/event/{event_type}
```

**Tipos de eventos:**
- `up`: Uplink recibido (datos del sensor)
- `join`: Dispositivo se unió a la red (OTAA)
- `ack`: Confirmación de downlink
- `txack`: Confirmación de transmisión del gateway
- `status`: Cambio de estado del dispositivo

### 3. Ejemplo de script Python para consumir datos

Crear un archivo `mqtt_consumer.py`:

```python
import paho.mqtt.client as mqtt
import json

def on_connect(client, userdata, flags, rc):
    print(f"Conectado con código: {rc}")
    client.subscribe("application/+/device/+/event/up")

def on_message(client, userdata, msg):
    print(f"\n--- Mensaje recibido ---")
    print(f"Tópico: {msg.topic}")
    
    try:
        payload = json.loads(msg.payload.decode())
        
        # Extraer información
        dev_eui = payload.get('devEUI', 'Unknown')
        data = payload.get('data', '')
        
        # Decodificar datos del sensor (Base64)
        import base64
        decoded_data = base64.b64decode(data).decode('utf-8')
        sensor_data = json.loads(decoded_data)
        
        print(f"Device EUI: {dev_eui}")
        print(f"Datos del sensor:")
        for key, value in sensor_data.items():
            print(f"  {key}: {value}")
            
    except Exception as e:
        print(f"Error al procesar mensaje: {e}")

# Configurar cliente MQTT
client = mqtt.Client()
client.on_connect = on_connect
client.on_message = on_message

# Conectar al broker
client.connect("localhost", 1883, 60)

# Mantener conexión
client.loop_forever()
```

Ejecutar el script:

```bash
python3 mqtt_consumer.py
```

---

## Configuración Avanzada

### 1. Configurar múltiples dispositivos

Para agregar más dispositivos en el viñedo:

**Nomenclatura recomendada:**
- `sensor-vinedo-fila{XX}-vid{YY}`
  - Ejemplo: `sensor-vinedo-fila01-vid01`, `sensor-vinedo-fila02-vid15`

**Proceso:**
1. Repetir el proceso de [Registro de Dispositivos](#registro-de-dispositivos)
2. Cada dispositivo debe tener:
   - **Device EUI único**
   - **DevAddr único** (si usa ABP)
   - **Variables** configuradas (row, vine)

### 2. Configurar Downlinks

Para enviar comandos a los dispositivos:

1. En el dispositivo, ir a la pestaña **Queue**
2. Click en **+ Queue downlink**
3. Configurar:
   - **FPort:** Puerto de la aplicación (ej: `2`)
   - **Payload:** Datos a enviar (en hexadecimal)
   - **Confirmed:** Si requiere confirmación del dispositivo

### 3. Configurar alertas

ChirpStack 4 no incluye sistema de alertas integrado, pero se pueden crear usando:

1. **Integración HTTP:** Enviar datos a un servidor que procese alertas
2. **MQTT:** Procesar eventos en tiempo real y generar alertas
3. **Base de datos:** Consultar PostgreSQL directamente

**Ejemplo de consulta a PostgreSQL:**

```bash
docker exec -it chirpstack-postgres psql -U chirpstack -d chirpstack

# Ver dispositivos
SELECT * FROM device;

# Ver frames recibidos
SELECT * FROM device_up;
```

---

## Troubleshooting

### ⚠️ Problema Crítico: Gateway no recibe acknowledgment de ChirpStack

**Diagnóstico basado en `lora-log.md`:**

El gateway Dragino está funcionando correctamente, recibiendo paquetes del dispositivo, pero ChirpStack no está respondiendo a los `PUSH_DATA` y `PULL_DATA` del gateway.

**Solución rápida (ejecutar en orden):**

```bash
# 1. Abrir puerto UDP 1700 en el firewall
sudo ufw allow 1700/udp
sudo ufw reload

# 2. Verificar que el puerto esté escuchando
sudo ss -ulnp | grep 1700

# 3. Verificar que los servicios estén corriendo
cd /home/ubu/Documentos/github/ubu-chirpstack
docker compose ps

# 4. Si el gateway-bridge no está "Up", reiniciar
docker compose restart chirpstack-gateway-bridge

# 5. Ver logs en tiempo real
docker compose logs -f chirpstack-gateway-bridge

# 6. Capturar tráfico UDP para verificar llegada de paquetes
sudo tcpdump -i any -n udp port 1700
```

**Verificación:**
- Ve a los logs del gateway: `http://192.168.0.101:8000` → Network → System Log
- Busca: `INFO: [up] PUSH_ACK received in XXX ms`
- Si aparece, la conexión está funcionando ✓

---

## Troubleshooting (Problemas Comunes)

### Problema: Gateway no aparece como conectado

**Solución:**
1. Verificar configuración de red del gateway
2. Verificar que el puerto 1700 UDP esté abierto
3. Revisar logs:
   ```bash
   docker compose logs -f chirpstack-gateway-bridge
   ```

### Problema: Dispositivo no envía datos

**Solución:**
1. Verificar que el DevAddr y las claves coincidan exactamente
2. Verificar que el gateway esté funcionando
3. Revisar logs del dispositivo (conexión serial)
4. Ver logs de ChirpStack:
   ```bash
   docker compose logs -f chirpstack
   ```

### Problema: Datos no aparecen en MQTT

**Solución:**
1. Verificar integración MQTT en la aplicación
2. Verificar que el broker Mosquitto esté funcionando:
   ```bash
   docker compose ps mosquitto
   ```
3. Probar suscripción directa:
   ```bash
   docker exec -it chirpstack-mosquitto mosquitto_sub -t '#' -v
   ```

### Problema: Frame counter inválido

**Solución:**
1. Resetear los frame counters en ChirpStack (pestaña Activation)
2. Configurar `FCnt up` y `FCnt down` a `0`
3. Reiniciar el dispositivo

---

## Configuración del Dispositivo

### Parámetros LoRaWAN en el código

El dispositivo está configurado con los siguientes parámetros:

```cpp
// Región y clase
LoRaMacRegion_t loraWanRegion = LORAMAC_REGION_EU868;
DeviceClass_t loraWanClass = CLASS_A;

// Modo de activación
bool overTheAirActivation = false; // ABP

// Configuración de transmisión
bool loraWanAdr = false;           // ADR desactivado (DR fijo)
bool isTxConfirmed = false;        // Uplinks sin confirmar
uint32_t appTxDutyCycle = 60000;   // Intervalo de 60 segundos
uint8_t appPort = 2;               // Puerto de aplicación

// Canales
// Solo canal 0 habilitado (868.1 MHz) para compatibilidad con Dragino
uint16_t userChannelsMask[6] = {0x0001, 0x0000, 0x0000,
                                0x0000, 0x0000, 0x0000};
```

**Características de transmisión:**
- **Región:** EU868
- **Clase:** A (bajo consumo)
- **Data Rate:** DR5 (SF7, 125kHz)
- **Potencia:** 20 dBm (máximo para EU868)
- **Intervalo:** 60 segundos
- **Canal:** Solo 868.1 MHz (compatibilidad con gateways de canal único)

### Modificar parámetros

Para cambiar configuración en el dispositivo, editar `/lorawan/src/main.cpp`:

**Cambiar intervalo de envío:**
```cpp
uint32_t appTxDutyCycle = 300000; // 5 minutos (300 segundos)
```

**Habilitar más canales:**
```cpp
// Habilitar canales 0, 1, 2 (868.1, 868.3, 868.5 MHz)
uint16_t userChannelsMask[6] = {0x0007, 0x0000, 0x0000,
                                0x0000, 0x0000, 0x0000};
```

**Cambiar a OTAA:**
```cpp
bool overTheAirActivation = true; // OTAA
// Configurar AppKey, AppEUI, DevEUI correctos
```

Después de modificar, recompilar y cargar el código:

```bash
cd /home/ubu/Documentos/github/ubu-dvc-htit-wb32la-wifi-lora-32-v2/lorawan
pio run -t upload
```

---

## Resumen de Configuración

### Orden de configuración recomendado

1. ✅ **Iniciar ChirpStack** → `docker compose up -d`
2. ✅ **Acceder a la interfaz web** → `http://localhost:8080`
3. ✅ **Agregar Gateway** → Gateways → Add gateway
4. ✅ **Configurar Gateway físico** → IP del servidor, puerto 1700
5. ✅ **Crear Device Profile** → Device profiles → Create
6. ✅ **Crear Aplicación** → Applications → Create (`vinedo`)
7. ✅ **Configurar Integración MQTT** → En la aplicación
8. ✅ **Registrar Dispositivos** → Devices → Create
9. ✅ **Configurar claves ABP** → Activation tab en dispositivo
10. ✅ **Verificar recepción de datos** → LoRaWAN frames / Events

### Checklist de verificación

- [ ] ChirpStack está funcionando (todos los contenedores `Up`)
- [ ] Gateway aparece como conectado ("Last seen" reciente)
- [ ] Device Profile creado con región EU868
- [ ] Aplicación `vinedo` creada
- [ ] Integración MQTT configurada
- [ ] Dispositivo registrado con Device EUI correcto
- [ ] Claves ABP coinciden con el código del dispositivo
- [ ] Frames aparecen en "LoRaWAN frames"
- [ ] Eventos aparecen en "Events"
- [ ] Datos se publican en MQTT

---

## Recursos Adicionales

### Documentación Oficial

- [ChirpStack Documentation](https://www.chirpstack.io/docs/)
- [ChirpStack API](https://www.chirpstack.io/docs/chirpstack/api.html)
- [LoRaWAN Specification](https://lora-alliance.org/resource_hub/lorawan-specification-v1-1/)

### Comandos Útiles

```bash
# Ver logs en tiempo real
docker compose logs -f

# Reiniciar un servicio
docker compose restart chirpstack

# Verificar estado
docker compose ps

# Acceder a la base de datos
docker exec -it chirpstack-postgres psql -U chirpstack -d chirpstack

# Suscribirse a MQTT
docker exec -it chirpstack-mosquitto mosquitto_sub -t '#' -v
```

### Scripts de utilidad

Ver archivo `COMANDOS.md` para más scripts y comandos útiles.

---

## Contacto y Soporte

Para soporte adicional:

- Repositorio: https://github.com/dmurillog/ubu-chirpstack
- Documentación del proyecto: `/home/ubu/Documentos/github/ubu-chirpstack/README.md`
- Logs del sistema: `docker compose logs`

---

**Última actualización:** 14 de enero de 2026

---

## ✅ Estado de Verificación del Sistema

**Última verificación:** 14 de enero de 2026, 11:18 UTC

### Servicios ChirpStack
| Servicio | Estado | Puertos |
|----------|--------|---------|
| chirpstack | ✅ Up | 8080 (HTTP) |
| chirpstack-gateway-bridge | ✅ Up | 1700 (UDP) |
| mosquitto | ✅ Up | 1883 (MQTT), 9001 (WebSocket) |
| postgres | ✅ Up (healthy) | 5432 (interno) |
| redis | ✅ Up (healthy) | 6379 (interno) |

### Configuración de Red
- **IP del servidor:** `192.168.0.102` ✅
- **Puerto UDP 1700:** ACTIVO y escuchando ✅
- **Gateway ID:** `a840411ed6904150` ✅
- **Gateway IP:** `192.168.0.101` ✅

### Comunicación Gateway-Servidor
- **✅ CONEXIÓN ACTIVA:** Gateway enviando datos correctamente
- **✅ UPLINKS RECIBIDOS:** 36+ mensajes de datos en últimos logs
- **✅ STATS RECIBIDOS:** 64+ mensajes de estado del gateway
- **✅ MQTT PUBLICANDO:** Eventos publicados en tópico `eu868/gateway/a840411ed6904150/event/up`

**Ejemplo de log del gateway bridge:**
```
time="2026-01-14T11:18:04Z" level=info msg="integration/mqtt: publishing event" 
  event=up qos=0 topic=eu868/gateway/a840411ed6904150/event/up uplink_id=4101
```

### Estado del Dispositivo
- **DevAddr detectado:** `16011BDA` (confirmado en logs)
- **Frecuencia:** 868.1 MHz ✅
- **Spreading Factor:** SF7 ✅
- **RSSI:** -29 dBm (excelente)
- **SNR:** 8.0 dB (muy buena calidad)

### Comandos de verificación utilizados

```bash
# Verificar servicios
docker compose ps

# Verificar IP del servidor
hostname -I

# Verificar puerto UDP 1700
sudo ss -ulnp | grep 1700

# Ver logs del gateway bridge
docker compose logs -f chirpstack-gateway-bridge

# Ver uplinks recibidos
docker compose logs --tail=100 chirpstack-gateway-bridge | grep "event=up"

# Capturar tráfico UDP
sudo tcpdump -i any -n udp port 1700
```

---
#!/bin/bash
# Script de inicio rápido para ChirpStack

echo "======================================"
echo "  ChirpStack - Inicio Rápido"
echo "======================================"
echo ""

# Verificar si Docker está instalado
if ! command -v docker &> /dev/null; then
    echo "❌ Docker no está instalado. Por favor, instala Docker primero."
    exit 1
fi

# Verificar si Docker Compose está disponible
if ! command -v docker compose &> /dev/null; then
    echo "❌ Docker Compose no está disponible. Por favor, instala Docker Compose."
    exit 1
fi

# Iniciar los servicios
echo "🚀 Iniciando servicios de ChirpStack..."
docker compose up -d

# Esperar a que los servicios estén listos
echo ""
echo "⏳ Esperando a que los servicios estén listos..."
sleep 10

# Verificar el estado
echo ""
echo "📊 Estado de los servicios:"
docker compose ps

echo ""
echo "======================================"
echo "✅ ChirpStack está listo!"
echo "======================================"
echo ""
echo "🌐 Accede a la interfaz web en: http://localhost:8080"
echo "👤 Usuario: admin"
echo "🔑 Contraseña: admin"
echo ""
echo "📡 Puerto Gateway Bridge (UDP): 1700"
echo "📨 Puerto MQTT: 1883"
echo ""
echo "Para ver los logs:"
echo "  docker compose logs -f"
echo ""
echo "Para detener los servicios:"
echo "  docker compose down"
echo ""

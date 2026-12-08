# Artesanía Viva

Proyecto Final – Herramientas de Desarrollo Profesional TIC (UTP).
Solución automatizada que integra IoT, RPA, IA generativa, un entorno 3D y contenedores para la difusión y la conservación de artesanía peruana.

## ¿Qué hace?

- Un **sensor simulado** publica la humedad y la temperatura de un puesto de feria cada 5 segundos por **MQTT**.
- Los datos se guardan en **InfluxDB** y se visualizan en tiempo real en **Grafana**.
- **n8n** recibe cada lectura; si la humedad supera el 80 %, pide a la **API de OpenAI** un análisis de conservación y envía una alerta por correo al artesano.
- Un **escenario 3D en Unity** (feria al aire libre recorrible en primera persona) presenta los puestos de exhibición.
- Todo el entorno se levanta con **Docker Compose** y se valida con un pipeline de **GitHub Actions**.

## Estructura del repositorio

```
artesania-viva/
├── .github/workflows/ci.yml   # Pipeline CI/CD
├── docker-compose.yml         # Servicios del proyecto
├── mosquitto/mosquitto.conf   # Broker MQTT
├── telegraf/telegraf.conf     # MQTT -> InfluxDB
├── simulador/sensor.sh        # Sensor simulado
└── n8n/                       # Flujo de n8n exportado (JSON)
```

## Requisitos

- Docker Desktop (con Docker Compose)
- Una API key de OpenAI y una cuenta de correo SMTP (solo para el flujo de alertas de n8n)

## Cómo ejecutarlo

```bash
docker compose up -d
docker compose ps
```

| Servicio  | Dirección                | Credenciales de demostración |
|-----------|--------------------------|------------------------------|
| Grafana   | http://localhost:3000    | admin / admin                |
| InfluxDB  | http://localhost:8086    | admin / admin12345           |
| n8n       | http://localhost:5678    | cuenta creada al iniciar     |
| MQTT      | localhost:1883           | sin autenticación (local)    |

Para detener los servicios sin borrar datos: `docker compose stop`.

## Flujo de n8n

1. Abrir n8n y elegir **Import from file**.
2. Seleccionar el JSON de la carpeta `n8n/`.
3. Crear las credenciales de MQTT (host `mosquitto`, puerto `1883`), OpenAI y SMTP.

Las credenciales no se guardan en el repositorio.

## CI/CD

El workflow `.github/workflows/ci.yml` se ejecuta en cada push o pull request a `main`:

1. **validar:** revisa `docker-compose.yml`, la sintaxis de `sensor.sh` y los JSON de n8n.
2. **desplegar-y-probar:** levanta los servicios IoT y verifica que lleguen datos a InfluxDB.

## Autora

Paola Maria Fernanda Artola Ruiz – Ingeniería de Sistemas e Informática, UTP.

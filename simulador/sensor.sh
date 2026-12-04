#!/bin/sh
while true; do
  H=$(awk 'BEGIN{srand(); printf "%.1f", 45+rand()*40}')
  T=$(awk 'BEGIN{srand(); printf "%.1f", 18+rand()*10}')
  mosquitto_pub -h mosquitto -t artesania/almacen/sensor1 -m "{\"humedad\":$H,\"temperatura\":$T}"
  echo "enviado humedad=$H temperatura=$T"
  sleep 5
done
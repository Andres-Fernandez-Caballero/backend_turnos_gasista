#!/usr/bin/env bash
set -Eeuo pipefail

ports=(8000 8025 8081 3307 5173)

command -v docker >/dev/null || { echo "No encuentro Docker."; exit 1; }
command -v ss >/dev/null || { echo "No encuentro ss (paquete iproute2)."; exit 1; }

echo "Deteniendo los servicios de este proyecto (sin borrar volúmenes)..."
docker compose down

for port in "${ports[@]}"; do
  mapfile -t pids < <(
    ss -H -ltnp "sport = :$port" 2>/dev/null |
      grep -oE 'pid=[0-9]+' |
      cut -d= -f2 |
      sort -u
  )

  if ((${#pids[@]} == 0)); then
    echo "Puerto $port: libre."
    continue
  fi

  echo "Puerto $port ocupado por:"
  for pid in "${pids[@]}"; do
    ps -p "$pid" -o pid=,comm=,args= || true
  done

  read -r -p "¿Enviar SIGTERM a esos procesos? [s/N] " answer
  if [[ "$answer" =~ ^[sS]$ ]]; then
    for pid in "${pids[@]}"; do
      if kill -TERM "$pid" 2>/dev/null; then
        echo "SIGTERM enviado al PID $pid."
      else
        echo "No pude cerrar el PID $pid; quizá requiere otros permisos."
      fi
    done
  fi
done

echo "Listo. Si un puerto sigue ocupado, revisa el proceso mostrado arriba."
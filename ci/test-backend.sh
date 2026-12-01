
#!/usr/bin/env bash
set -euo pipefail

echo "TEST: Verificando MongoDB..."
docker compose exec -T mongodb mongosh --quiet \
  --eval 'if (db.adminCommand({ping: 1}).ok !== 1) quit(1)'

echo "TEST: Verificando Express..."
status=$(curl -s -o /dev/null -w "%{http_code}" \
  http://localhost:4003/)

if [ "$status" = "000" ]; then
  echo "ERROR: Express no responde"
  exit 1
fi

echo "Express responde con HTTP $status"
echo "TEST completado correctamente"

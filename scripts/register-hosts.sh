#!/bin/bash
set -e

ZABBIX_URL="http://master:30080/api_jsonrpc.php"
USER="Admin"
PASS="zabbix"

# Аутентификация
TOKEN=$(curl -sS -X POST "$ZABBIX_URL" \
  -H 'Content-Type: application/json' \
  -d "{
    \"jsonrpc\": \"2.0\",
    \"method\": \"user.login\",
    \"params\": {
      \"username\": \"$USER\",
      \"password\": \"$PASS\"
    },
    \"id\": 1
  }" | jq -r '.result')

echo "Token: $TOKEN"

# Получить ID шаблона "Linux by Zabbix agent active"
TEMPLATE_ID=$(curl -sS -X POST "$ZABBIX_URL" \
  -H 'Content-Type: application/json' \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "jsonrpc": "2.0",
    "method": "template.get",
    "params": {
      "filter": {
        "host": ["Linux by Zabbix agent active"]
      }
    },
    "id": 2
  }' | jq -r '.result[0].templateid')

echo "Template ID: $TEMPLATE_ID"

# Создать хосты
for NODE in master slave01 slave02 slave03; do
  NODE_IP=$(kubectl get node "$NODE" -o json | jq -r '.status.addresses[] | select(.type=="InternalIP") | .address')
  echo "Creating host: $NODE ($NODE_IP)"
  curl -sS -X POST "$ZABBIX_URL" \
    -H 'Content-Type: application/json' \
    -H "Authorization: Bearer $TOKEN" \
    -d "{
      \"jsonrpc\": \"2.0\",
      \"method\": \"host.create\",
      \"params\": {
        \"host\": \"$NODE\",
        \"interfaces\": [
          {
            \"type\": 1,
            \"main\": 1,
            \"useip\": 1,
            \"ip\": \"$NODE_IP\",
            \"dns\": \"\",
            \"port\": \"10050\"
          }
        ],
        \"groups\": [
          {\"groupid\": \"2\"}
        ],
        \"templates\": [
          {\"templateid\": \"$TEMPLATE_ID\"}
        ]
      },
      \"id\": 3
    }" | jq .
done

echo "Done"

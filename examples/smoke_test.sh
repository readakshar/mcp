#!/usr/bin/env bash
set -euo pipefail

ENDPOINT="${READAKSHAR_MCP_URL:-https://readakshar.com/mcp}"

echo "==> 1. Listing MCP tools from ${ENDPOINT}"
curl -fsS -X POST "${ENDPOINT}" \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}' \
  | python3 -c 'import sys,json; tools=json.load(sys.stdin)["result"]["tools"]; print(f"OK: {len(tools)} tools ->", ", ".join(t["name"] for t in tools))'

echo "==> 2. Calling get_verse(bg-02-047)"
curl -fsS -X POST "${ENDPOINT}" \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"get_verse","arguments":{"verse_id":"bg-02-047"}}}' \
  | python3 -c 'import sys,json; text=json.load(sys.stdin)["result"]["content"][0]["text"]; print(text[:280].replace("\n", " "))'

echo "==> 3. Calling verify_prosody (Bhagavad Gita 1.1 - Anustubh)"
curl -fsS -X POST "${ENDPOINT}" \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"verify_prosody","arguments":{"text":"धर्मक्षेत्रे कुरुक्षेत्रे समवेता युयुत्सवः । मामकाः पाण्डवाश्चैव किमकुर्वत सञ्जय ॥","lang":"sa"}}}' \
  | python3 -c 'import sys,json; text=json.load(sys.stdin)["result"]["content"][0]["text"]; print(text[:280].replace("\n", " "))'

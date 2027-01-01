#!/usr/bin/env python3
"""Minimal zero-dependency Python client for the ReadAkshar MCP server.

Usage:
    python3 examples/client.py "Bhagavad Gita 2.47"
    python3 examples/client.py "धर्मक्षेत्रे कुरुक्षेत्रे"
"""

import json
import os
import sys
import urllib.request

ENDPOINT = os.environ.get("READAKSHAR_MCP_URL", "https://readakshar.com/mcp")


def mcp_call(method: str, params: dict, req_id: int = 1) -> dict:
    payload = json.dumps({
        "jsonrpc": "2.0",
        "id": req_id,
        "method": method,
        "params": params,
    }).encode("utf-8")
    req = urllib.request.Request(
        ENDPOINT,
        data=payload,
        headers={
            "Content-Type": "application/json",
            "Accept": "application/json, text/event-stream",
            "User-Agent": "readakshar-mcp-example/1.0",
        },
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=15) as resp:
        return json.loads(resp.read().decode("utf-8"))


def main() -> None:
    query = " ".join(sys.argv[1:]).strip() or "Bhagavad Gita 2.47"
    res = mcp_call("tools/call", {"name": "search_verses", "arguments": {"query": query, "limit": 3}})
    content = res["result"]["content"][0]["text"]
    print(content)


if __name__ == "__main__":
    main()

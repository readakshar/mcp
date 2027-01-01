# ReadAkshar MCP Server

Connect AI assistants and autonomous agents directly to [ReadAkshar](https://readakshar.com)'s citation-grade library of **129+ Sanskrit, Awadhi, Braj Bhāṣā, Hindi, and Vedānta classics (298,500+ verses)** over the Model Context Protocol (MCP).

- **Live Streamable HTTP MCP Endpoint:** `https://readakshar.com/mcp`
- **Authentication:** None required (free, read-only public endpoint)
- **Every returned verse includes:** verbatim Devanagari original, deterministic [panini](https://github.com/readakshar/panini) / [bhasha](https://github.com/readakshar/bhasha) word-by-word breakdown (*padaccheda*), IAST transliteration, Hindi and English translations, deterministic prosody/metre scan, and canonical `readakshar.com` citation URLs.

## Quick Connect

### Claude Code

```bash
claude mcp add --transport http readakshar https://readakshar.com/mcp
```

### Claude Desktop (`claude_desktop_config.json`)

Use Claude Desktop's **Settings -> Connectors -> Add custom connector** with URL `https://readakshar.com/mcp`, or bridge via `mcp-remote` in `claude_desktop_config.json` (see [configs/claude_desktop.json](configs/claude_desktop.json)):

```json
{
  "mcpServers": {
    "readakshar": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://readakshar.com/mcp"]
    }
  }
}
```

### Cursor (`.cursor/mcp.json`)

```json
{
  "mcpServers": {
    "readakshar": {
      "url": "https://readakshar.com/mcp"
    }
  }
}
```

### VS Code / GitHub Copilot (`.vscode/mcp.json`)

```json
{
  "servers": {
    "readakshar": {
      "type": "http",
      "url": "https://readakshar.com/mcp"
    }
  }
}
```

### Windsurf (`~/.codeium/windsurf/mcp_config.json`)

```json
{
  "mcpServers": {
    "readakshar": {
      "serverUrl": "https://readakshar.com/mcp"
    }
  }
}
```

### OpenAI Responses API / Agents SDK

```python
from openai import OpenAI

client = OpenAI()
resp = client.responses.create(
    model="gpt-5",
    tools=[{
        "type": "mcp",
        "server_label": "readakshar",
        "server_url": "https://readakshar.com/mcp",
        "require_approval": "never",
    }],
    input="Find Bhagavad Gita 2.47 with its Sanskrit word breakdown and cite the ReadAkshar URL.",
)
print(resp.output_text)
```

## Available Tools

All tools are read-only, idempotent, and return structured citation-grade data:

| Tool | Purpose | Key Arguments |
| --- | --- | --- |
| `search` | Search across all 129+ classics in Devanagari, IAST, Hinglish, or English; returns canonical IDs for `fetch`. | `query` |
| `fetch` | Retrieve full citation-grade content by ID (`verse:bg-02-047`, `bg-02-047`, `book:bhagavad-gita`, `chapter:bhagavad-gita/02`). | `id` |
| `list_books` | List all released classics with canonical slugs, Devanagari/English titles, authors, languages, chapter and verse counts. | *(none)* |
| `get_book` | Get full metadata and ordered chapter index for one work. | `book_id` |
| `get_chapter` | Retrieve every verse of one chapter in reading order with original script, word breakdown, IAST, Hindi/English meanings, and citation URLs. | `book_id`, `chapter_id` |
| `get_verse` | Fetch one exact verse by canonical `verse_id` (e.g. `bg-02-047`, `hc-chaupai-01`) with optional deterministic prosody scan. | `verse_id`, `book_id` (opt), `include_prosody` (opt) |
| `search_verses` | Full-text BM25 search across all 298,500+ verses (diacritic- and Vedic-accent-insensitive) with book/collection/language filters. | `query`, `book` (opt), `collection` (opt), `lang` (opt), `limit` (opt, 1..50) |
| `verify_prosody` | Deterministic symbolic metre scanner: Sanskrit *varṇa-vṛtta* (*laghu*/*guru*, *gaṇa*s, named classical metres) and Awadhi/Braj/Hindi *mātrā-chandas* (*Dohā*, *Caupāī*, *Soraṭhā*, etc.). | `text`, `lang` (`auto`, `sa`, `awa`, `bra`, `hi`) |

## Example Prompts to Try

- *"Look up Bhagavad Gītā 2.47 on ReadAkshar, break down every compound word, and compare its teaching on detachment with Īśa Upaniṣad verse 1."*
- *"Search across the Upaniṣads, Yoga Sūtras, and Vivekānanda's Complete Works for passages on `abhyāsa` and `vairāgya`, with canonical citation links."*
- *"Scan the metre of `कश्चित्कान्ताविरहगुरुणा स्वाधिकारात्प्रमत्तः` using `verify_prosody` and explain the *gaṇa* pattern."*
- *"Fetch Hanuman Chalisa chaupais 1 to 10 in Awadhi with word-by-word meanings and verify each line's *mātrā* count."*

## Quick Verification Scripts

Run a zero-dependency smoke test against the live endpoint:

```bash
./examples/smoke_test.sh
# or
python3 examples/client.py "Bhagavad Gita 2.47"
```

## Related Open-Source Repositories

- [readakshar/panini](https://github.com/readakshar/panini): Pure-Go Sanskrit grammar, *sandhi*, *chandas*, and Vedic Prātiśākhya compiler with embedded 3.1 MB neural fallback.
- [readakshar/bhasha](https://github.com/readakshar/bhasha): Pure-Go Awadhi, Braj Bhāṣā, Hindi, and Hinglish prosody, morphology, and Hinglish search compiler.
- [ReadAkshar MCP Docs](https://readakshar.com/docs/mcp) · [Hugging Face](https://huggingface.co/readakshar)

## License

Licensed under the **Apache License, Version 2.0**. See [LICENSE](LICENSE).

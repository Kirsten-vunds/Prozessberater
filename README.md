# n8n Prozessberater

KI-gestützte Prozessanalyse und BPMN-Modellierung für Workflow-Automatisierung mit n8n.

## Features

- 📝 **Interaktives Formular** für Prozessbeschreibung
- 🤖 **KI-gestützte Analyse** mit Claude 3.5 Sonnet (Primary) oder GPT-4o (Fallback)
- 📊 **BPMN-Diagramm-Generierung** mit Mermaid
- 📄 **Multiple Exports**: PDF, HTML, Markdown
- ✅ **Intelligente Bedingungserkennung** (explizit & implizit)
- 🔄 **Workflow-Ende-Logik** für korrekte BPMN-Modellierung
- 🛡️ **DSGVO-Hinweise** und Datenschutz-Berücksichtigung

## Setup

### 1. API-Keys konfigurieren (Optional)

⚠️ **Die Anwendung funktioniert auch OHNE API-Keys!** Sie verwendet dann eine intelligente regelbasierte Fallback-Logik.

**Für KI-gestützte Analyse (optional):**

Öffnen Sie `prozessberater.html` und fügen Sie Ihre API-Keys ein:

```javascript
// Zeile ~870: Claude API Key (empfohlen)
const CLAUDE_API_KEY = 'sk-ant-...';

// Zeile ~914: OpenAI API Key (Fallback)
const OPENAI_API_KEY = 'sk-...';
```

**API-Keys erhalten:**
- **Claude**: https://console.anthropic.com/
- **OpenAI**: https://platform.openai.com/api-keys

**🔒 SICHERHEIT**: Commiten Sie NIEMALS API-Keys in Git! Die Keys sollten nur lokal hinzugefügt werden.

### 2. Lokaler Server

Wegen CORS-Einschränkungen muss die Datei über einen Webserver geladen werden:

```bash
# Python Server
python3 -m http.server 8000

# Dann öffnen: http://localhost:8000/prozessberater.html
```

### 3. Deployment auf fly.io (empfohlen)

```bash
fly launch
fly deploy
```

## Verwendung

1. **Formular ausfüllen**: Beschreiben Sie Ihren Automatisierungsprozess
2. **KI-Analyse**: Claude/GPT analysiert und erstellt BPMN-Diagramm
3. **Ergebnisse**:
   - BPMN-Visualisierung
   - n8n Node-Empfehlungen
   - Implementierungsschritte
   - Risiken & Optimierungen
4. **Export**: PDF, HTML oder Markdown herunterladen

## Technologie-Stack

- **Frontend**: Pure HTML/CSS/JavaScript
- **KI**: Claude 3.5 Sonnet, GPT-4o
- **Diagramme**: Mermaid.js
- **PDF**: jsPDF, html2canvas

## BPMN-Konformität

Das Tool generiert BPMN 2.0-konforme Diagramme mit:
- Start/End Events
- Tasks
- Exclusive Gateways (XOR)
- Korrekte Ja/Nein-Pfade für negative/positive Bedingungen
- Multiple End-Events für verschiedene Abbruchgründe

## Lizenz

MIT

## Autor

Erstellt mit Claude Code

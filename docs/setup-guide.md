# Setup Guide - AI Journal Rotation

Korak-po-korak vodič za postavljanje i korišćenje AI Journal Rotation sistema.

## 📋 Prvo: Kreirajte GitHub Repo

1. Otiđite na [GitHub.com](https://github.com)
2. Kliknite na **+** u gornjem desnom uglu
3. Izaberite **New repository**
4. Unesite naziv repozitorijuma: `ai-journal-rotation`
5. Description možete pustiti prazno ili kopirati README.md sadržaj
6. **Public/Private**: Birajte šta želite (preporučujem Private dok ne budete spremni)
7. Kliknite **Create repository**
8. GitHub će kreirati prazan repozitorijum

## 📤 Učitavanje Fajlova u GitHub Repo

Dve opcije:

### Opcija 1: Git CLI (Preporučeno za manualno korišćenje)

```bash
# Idite u folder sa kreiranim fajlovima
cd "/home/rlendvaj/Documents/Default Project/ai-journal-rotation"

# Inicijalizujte novi git repo
git init

# Dodajte sve fajlove
git add .

# Proverite šta se dodaje
git status

# Obavite commit (ručno!)
git commit -m "Initial commit: AI Journal Rotation setup files"

# Vidite da li imate remote GitHub link
git remote -v

# Ako nemate remote, dodajte svoj GitHub repo URL
git remote add origin https://github.com/VAŠ_USER/ai-journal-rotation.git

# Push na GitHub
git push -u origin main
```

### Opcija 2: Drag-and-Drop (Jednostavnije)

1. Idite na vaš GitHub repo stranice
2. Kliknite "Upload files"
3. Promeštajte folder `ai-journal-rotation` u upload prozor
4. Kliknite "Commit changes"

## 🔧 Podešavanje Foldera

Pošto su folderi već kreirani, samo ih proverite:

```bash
cd "/home/rlendvaj/Documents/Default Project/ai-journal-rotation"
ls -la ai-journal/
```

Treba da vidite:
- `chatgpt/`
- `claude-free/`
- `ollama-local/`

Ako neki folder nedostaje, kreirajte ga ručno:

```bash
mkdir -p ai-journal/chatgpt
mkdir -p ai-journal/claude-free  
mkdir -p ai-journal/ollama-local
```

## 🌐 Instalacija Obsidian Web Clipper Extensions

### Za Brave Browser:
1. Otvorite Chrome Web Store (Brave koristi isti)
2. Pretražite "Obsidian Web Clipper"
3. Kliknite **Add to Chrome**
4. Restartujte pretraživač

### Za Firefox:
1. Otiđite na [Firefox Add-ons](https://addons.mozilla.org/firefox/)
2. Pretražite "Obsidian Web Clipper"
3. Kliknite **Add to Firefox**
4. Restartujte browser

### Za Helium Browser:
Helium koristi istu ekstenziju kao Chrome/Brave - instalirajte preko Google Chrome Web Store-a.

## ✨ Prva Korišćenje

### 1. Počinjete sa ChatGPT/Claude

1. Otvorite [chat.openai.com](https://chat.openai.com) ili [claude.ai](https://claude.ai)
2. Razgovarajte sa AI-om o svom projektu
3. Kada dobijete koristan odgovor:
   - Kliknite na Obsidian Web Clipper ikonicu (ikonicaObsidiana u toolbar-u)
   - Odaberite folder: `ai-journal/chatgpt` ili `claude-free`
   - Unesite naziv fajla (npr. "Chat-2024-12-26")
   - Kliknite save

### 2. Git Commit Ručno

```bash
cd "/home/rlendvaj/Documents/Default Project/ai-journal-rotation"
git add ai-journal/chatgpt/*
git commit -m "Add important ChatGPT session from $(date +%Y-%m-%d)"
git push origin main
```

### 3. Sinhronizacija sa Ollama

Kada vam istekne quota:

```bash
cd "/home/rlendvaj/Documents/Default Project/ai-journal-rotation"
node scripts/summarize-for-ollama.js ai-journal/chatgpt ai-journal/ollama-local/context.md
cat ai-journal/ollama-local/context.md
```

Čitajte `context.md` i kopirajte ključne informacije u OpenCode/Ollama.

## 🔄 Radni Dijagram

Proces izgleda ovako:

```mermaid
graph LR
    A[GitHub] -->|Download| B[Local Folder]
    B --> C[ChatGPT via Web Clipper]
    B --> D[Claude via Web Clipper]
    C --> E[Git Commit]
    D --> E
    E --> F[AI Journal Rotation]
    F --> G[Ollama Local via OpenCode]
```

## 📚 Dodatni Resursi

- [README.md](../README.md) - Glavni pregled projekta
- [Workflow diagram](./workflow-diagram.md) - Detaljni Mermaid dijagrami
- Skripte u `scripts/` folderu za različite operacije

## ❓ Česta Pitanja

**Q: Da li moram da commitujem svaki fajl?**

A: Ne! To je vaš izbor. Možete birati šta da sinhronizujete na GitHub i šta da ostavite lokalno (manje bitni chat-ovi).

**Q: Kako da vratim iz backup-a?**

A: Koristite `backups/` folder - svaki fajl u njemu ima datum u imenu. Možete ručno kopirati potrebnu verziju nazad u foldere.

**Q: Šta ako Ollama nije pokrenut?**

A: To je OK! Sistem je dizajniran tako da radi sa ili bez lokalnih AI modela. Cloud AI (ChatGPT/Claude) i dalje dostupni su kao glavna opcija.

**Q: Da li treba koristiti git ignore?**

A: Ne, `gitignore` samo isključuje privremene fajlove (.log, node_modules). Sve ostalo možete ručno birati da commitujete ili ne.

## 🎓 Preporuke za Korišćenje

1. **Koristite Obsidian Web Clipper** umesto automatskih skripta - više kontrole
2. **Git commitujte selektivno** - samo važnije sesije
3. **Redovne backup-ove** sa `backup-daily.sh`
4. **Ollama kao fallback** - uvek imajte lokalne fajlove kao rezervu

Srećno kod korišćenja! 🎉

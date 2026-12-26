# AI Journal Rotation

Hibridni sistem za nespretn rad sa Cloud AI (ChatGPT/Claude) i lokalnim Ollama + Obsidian modelima.

## 📋 Šta je ovo?

Ovaj repozitorijum služi kao centralno mesto za upravljanje kontekstom između:
- **Cloud AI** (ChatGPT, Claude - besplatni kvote)
- **Local AI** (Ollama + OpenCode - lokalni modeli bez quota limitacija)

Kada vam istekne besplatna kvaota, možete prebaciti na lokalne modele uz očuvanje projekta.

## 📁 Folder Struktura

```
ai-journal-rotation/
├── ai-journal/                    # Glavni folder za AI žurnal
│   ├── chatgpt/                  # ChatGPT sesije (ručni savez)
│   ├── claude-free/              # Claude besplatne sesije
│   └── ollama-local/             # Lokalni Ollama interakcije
├── scripts/                      # Korisni skripti
│   ├── copy-to-obsidian.sh       # Sačuvaj ChatGPT/Claude odgovor u Obsidian
│   ├── summarize-for-ollama.js   # Komprimiraj kontekst za lokalni model
│   └── migrate-context.sh        # Master skripta za sinhronizaciju
├── backups/                      # Dnevne sigurnosne kopije
└── docs/                         # Dokumentacija
    ├── setup-guide.md            # Korak-po-korak postavka
    └── workflow-diagram.md       # Radni dijagrami (Mermaid)
```

## 🚀 Brzo Početno Korišćenje

### 1. Kreiraj GitHub Repo

Kreirajte repozitorijum na GitHub-u nazvan `ai-journal-rotation` koristeći ovu README.md kao opis.

### 2. Ručni Git Radni Proces (Preporučeno)

```bash
# Uključite git ako još niste
cd ~/Documents/Default\ Project/ai-journal-rotation
git init

# Dodajte sve fajlove
git add .

# Proverite šta se dodaje
git status

# Obavite commit (ručno!)
git commit -m "Initial commit: setup files"
```

### 3. Kopirajte sa ChatGPT/Claude

Kada dobijete odgovor od AI-ja koji želite da sačuvate:

**Korišćenje Obsidian Web Clipper:**
1. Instalirajte Obsidian Web Clipper ekstenziju za Brave, Helium ili Firefox
2. Otvorite ChatGPT/Claude sažetke u web pretraživaču
3. Kliknite na Obsidian Web Clipper dugme (ikonica Obsidiana)
4. Odaberite folder `ai-journal/chatgpt` ili `ai-journal/claude-free`
5. Sačuvajte saznači kao "Obsidian-Clip" ili drugu značku

**Alternativno - copy-to-obsidian.sh:**
```bash
./scripts/copy-to-obsidian.sh "tvoj odgovor ovde" "ChatGPT-2024-12-26"
```

### 4. Sinhronizujte sa Ollama

Kada želite prebaciti na lokalni model:

```bash
# Sažmite kontekst za Ollama
node scripts/summarize-for-ollama.js ai-journal/chatgpt/latest.md > ollama-local/context.md

# Proverite foldere
ls ai-journal/
```

### 5. Dnevna Sigurnosna Kopija

```bash
./scripts/backup-daily.sh
```

## 📝 Radni Proces

### Korak 1: Korišćenje Cloud AI

- Otvorite ChatGPT ili Claude kroz Obsidian Web Clipper
- Sačuvajte odgovore u `ai-journal/chatgpt` ili `claude-free`
- Komitujte git-ovim ručno (vidi sekciju 3)

### Korak 2: Sinhronizacija na Lokalni Model

- Kada vam istekne quota, izvršite `scripts/migrate-context.sh`
- Ovo generiše fajlove za migraciju sa cloud-a na local
- Prebacite se na lokalne modele koristeći OpenCode

### Korak 3: Dnevno Čuvanje

- Pokrenite `backup-daily.sh` svake noći
- Git commitujte samo ako ste napravili značajne promene

## 🔒 Sigurnosna Kopija

- Skripte automatski kreiraju daily backup u folderu `backups/`
- Backup se čuva kao tekstualni fajl sa datumom i sadržajem interakcije
- Možete ga ručno kopirati u Obsidian kada je potrebno

## 📖 Dodatna Dokumentacija

Vidite `docs/setup-guide.md` za detaljan vodič za podešavanje.

Proverite `docs/workflow-diagram.md` za vizuelni prikaz procesa.

## 🛠️ Skripte

| Skripta | Opis | Korišćenje |
|---------|------|------------|
| `copy-to-obsidian.sh` | Sačuvaj AI odgovor iz ChatGPT/Claude | Ručno kopirajte odgovor i pokrenite sa fajlnim putem kao parametrom |
| `summarize-for-ollama.js` | Sažmite dugotrajne interakcije | Koristite za kompresiju konteksta pre prelaska na lokalni model |
| `migrate-context.sh` | Master sinhronizacija | Generiše fajlove za migraciju sa cloud-a na local |
| `backup-daily.sh` | Dnevna sigurnosna kopija | Automatski backup svih foldera u `backups/` |

## ⚠️ Važne Napomene

- **Ručni Git Workflow**: Nemojte koristiti automatske skripte za git commit - to sprečava sinkronizaciju manje važnih razgovora
- **Sve fajlove možete commitovati**: Budite selektivni u procesu commitovanja ako želite da izbegnete sinhronizaciju manje važnih chat-ova
- **Ollama je vaša sigurnosna mreža**: Uvek imajte lokalne fajlove kao rezervu
- **Obsidian Web Clipper**: Najbolji način za ručno preskakanje odgovora bez automatske sinkronizacije

## 🔄 Workflow Pregled

```mermaid
graph TD
    A[ChatGPT/Claude] -->|Web Clipper| B(ai-journal/chatgpt)
    C[Claude Free] -->|Web Clipper| D(ai-journal/claude-free)
    E[[Local Ollama]] -->|OpenCode| F(ai-journal/ollama-local)
    B -->|summarize-for-ollama.js| F
    D -->|summarize-for-ollama.js| F
    F -->|migrate-context.sh| G[Git Commit]
    G -->|backup-daily.sh| H[backups/]
```

## 📞 Kontakt

Ovaj sistem je dizajniran za jednostavno korišćenje bez složene automatizacije. Slobodno prilagodite skripte prema svojim potrebama.

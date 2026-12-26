# Workflow Dijagrami za AI Journal Rotation

Ovo su Mermaid dijagrami koji prikazuju radni proces sistema.

## 📊 Glavni Workflow

```mermaid
graph TD
    A[Cloud AI - ChatGPT/Claude] -->|1. Besplatna kvaota| B(Obsidian Web Clipper)
    B -->|2. Sačuvaj odgovor| C[ai-journal/chatgpt/ ili claude-free/]
    C -->|3. Ručni Git Commit| D[GitHub Remote]
    
    E[Local Models - Ollama] -->|4. OpenCode| F(ai-journal/ollama-local/)
    
    C -.->|5. Kada istekne quota| G[summarize-for-ollama.js]
    G -->|6. Sažmi kontekst| F
    
    F -->|7. Preuzimanje fajlova| E
    
    H[Git Commit] -->|8. Dnevno| I[backup-daily.sh]
    I -->|9. Kreiraj backup| J[backups/ folder]
    
    K[(GitHub)] -.->|10. Download| C
    
    style A fill:#ff6b6b,stroke:#333
    style E fill:#4ecdc4,stroke:#333
    style B fill:#95e1d3,stroke:#333
    style J fill:#ffeaa7,stroke:#333
```

## 🔄 Sinhronizacija Cloud ↔ Local

```mermaid
sequenceDiagram
    participant User as Korisnik
    participant ChatGPT as ChatGPT/Claude
    participant WebClipper as Obsidian Web Clipper
    participant LocalFolder as Local Folder (Git)
    participant GitHub as GitHub Remote
    
    Note over User,ChatGPT: 1. Korišćenje Cloud AI sa besplatnom kvotom
    
    User->>ChatGPT: Postavlja pitanje i dobija odgovor
    ChatGPT-->>User: Povraća odgovor
    User->>WebClipper: Klikne na save dugme
    WebClipper-->>LocalFolder: Sačuva u chatgpt/ ili claude-free/
    
    Note over User,LocalFolder: 2. Rad i dalje sa Cloud AI
    
    User->>LocalFolder: Git commit (ručno!)
    LocalFolder->>GitHub: Push na remote (opciono)
    
    Note over User,ChatGPT: 3. Korišćenje lokalnih AI modela kad quota istekne
    
    User->>summarize-for-ollama.js: Pokreće kontekst sažimanje
    summarize-for-ollama.js->>LocalFolder: Generiše context.md
    LocalFolder->>User: Korisnik čita i kopira kontekst
    
    User->>OpenCode/Ollama: Nastavlja rad lokalno
    
    alt Git repo is synced with GitHub
        User->>GitHub: Download fajlova
        GitHub-->>LocalFolder: Sinhronizacija sa local folderom
    else Git repo not on GitHub yet
        User->>CloudAI: Nastavi da koristi besplatnu kvotu
    end
    
    Note over User,WebClipper: 4. Dnevni backup
    
    User->>backup-daily.sh: Pokreće dnevno čuvanje
    backup-daily.sh-->>backups/: Kreira backup fajl
    
```

## 🎯 Prekidanje i Vraćanje (Fallback Workflow)

```mermaid
flowchart TD
    START([Besplatna kvaota istekla]) --> CHECK{Imate li lokalne fajlove?}
    
    CHECK -- DA --> READ[Preuzmite context.md iz ollama-local]
    READ --> MIGRATE[Kopiруйте ključne informacije u Obsidian/OpenCode]
    MIGRATE --> SWITCH{Da li želite nastaviti?}
    SWITCH -- DA --> OLLAMA[Use local models via Ollama]
    
    CHECK -- NE --> CREATEBACKUP[Kreirajte backup sa backup-daily.sh]
    CREATEBACKUP --> WAIT[Sačekajte dok ne preuzmete novu kvaotu]
    WAIT --> NEWQUOTA[ChatGPT/Claude nova kvaota dostupna]
    NEWQUOTA --> BACKTOCLOUD[Pređite nazad na Cloud AI]
    
    OLLAMA -.->|Kada potrebni novi podaci| BACKTOCLOUD
    
    style START fill:#e17055,stroke:#333
    style CHECK fill:#ffeaa7,stroke:#333
    style MIGRATE fill:#81ecec,stroke:#333
    style OLLAMA fill:#55efc4,stroke:#333
    style WAIT fill:#fab1a0,stroke:#333
```

## 📂 Folder Struktura i Flow

```mermaid
mindmap
  root((AI Journal<br/>Rotation))
    ai-journal
      chatgpt
        ::icon(fa fa-comment-alt)
        Cloud AI sesije
        Sačuvane kroz Web Clipper
        Git commitovanje (opciono)
      claude-free
        ::icon(fa fa-comments)
        Claude besplatne kvote
        Isto kao i chatgpt folder
      ollama-local
        ::icon(fa fa-robot)
        Lokalni modeli Ollama
        Context.md sažetci
        OpenCode integracija
    scripts
      copy-to-obsidian.sh
      summarize-for-ollama.js
      migrate-context.sh
      backup-daily.sh
    backups
      ::icon(fa fa-archive)
      Dnevne sigurnosne kopije
      Format: backup-YYYYMMDD_HHMMSS/
    docs
      setup-guide.md
      workflow-diagram.md
```

## 🔄 Git Workflow (Manual Commit Process)

```mermaid
gantt
    title Ručni Git Workflow Proces
    dateFormat  YYYY-MM-DD
    section Cloud AI Interakcije
    Čitanje odgovora od ChatGPT/Claude       :done,    des1, 1d
    Sačuvanje putem Web Clipper-a             :active,  des2, 1d
    
    section Git Process
    git add - Dodavanje fajlova              :crit,    des3, 1d
    git status - Provera                     :         des4, 1d
    git commit -m "message"                   :crit,    des5, 1d
    git push - Push na GitHub (opciono)      :         des6, 1d
    
    section Ollama Migration
    Run summarize-for-ollama.js              :active,  mig1, 1d
    Review context.md                        :         mig2, 1d
    Copy to OpenCode/Ollama                  :done,    mig3, 1d
    
    section Backup
    Daily backup creation                     :backup1,  1d
    Git commit for backup (opciono)          :         backup2, 1d
```

## 🧭 Radni Put

```mermaid
graph TD
    A[(ChatGPT/Claude Cloud AI)] --> B{Korišćenje}
    B -- Besplatna kvaota je dostupna --> C[Obsidian Web Clipper]
    C --> D[ai-journal/chatgpt/]
    D --> E[Ručni Git Commit]
    
    F[Claude.ai Free Tier] -->|Isto kao i ChatGPT| G[ai-journal/claude-free/]
    G --> E
    
    H{Kada istekne quota}
    D -.->|Sažmi kontekst| I[[summarize-for-ollama.js]]
    G -.->|Sažmi kontekst| I
    
    I --> J[ai-journal/ollama-local/context.md]
    J --> K[OpenCode/Ollama Local Models]
    
    L[(GitHub Remote)] -- Download --> D
    M[(GitHub Remote)] -- Download --> G
    N[(GitHub Remote)] -- Download --> J
    
    style A fill:#e17055,stroke:#333
    style H fill:#fdcb6e,stroke:#333
    style I fill:#00b894,stroke:#333
    style K fill:#74b9ff,stroke:#333
```

## ⚙️ Skripti i Njihovo Korišćenje

```mermaid
mindmap
  root(Skripte)
    copy-to-obsidian.sh
      Opis: Sačuvaj odgovor AI iz web-a
      Input: Tekst od ChatGPT/Claude
      Output: .txt fajl u ai-journal/
      Korišćenje: Ručno kopirajte tekst i pokrenite
    summarize-for-ollama.js
      Opis: Sažmite kontekst za Ollama
      Input: Folder sa AI interakcijama
      Output: context.md u ollama-local/
      Format: Markdown sa ključnim tačkama
    migrate-context.sh
      Opis: Master skripta za sinhronizaciju
      Akcije:
        Summarization
        Backup creation
        Migration report
    backup-daily.sh
      Opis: Dnevna sigurnosna kopija
      Output: backups/backup-YYYYMMDD_HHMMSS/
      Upotreba: Ručno ili kroz cron za automatsko dnevno čuvanje
```

## 📝 Napomene

1. **Git Workflow je ručni**: Svesni ste što ne koristite automatski commit process - to vam omogućava da birate šta da sinhronizujete i šta ne
2. **.gitignore nije obavezan**: Sve fajlove možete commitovati, ali budite selektivni
3. **Local fallback**: Ollama je vaša sigurnosna mreža ako cloud AI istekne
4. **Obsidian Web Clipper**: Najbolja opcija za ručno preskakanje odgovora bez automatske sinkronizacije

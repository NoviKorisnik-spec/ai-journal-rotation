const fs = require('fs');
const path = require('path');

/**
 * summarize-for-ollama.js
 * Komprimira kontekst za lokalni Ollama model
 * 
 * Upotreba:
 *   node scripts/summarize-for-ollama.js input-folder output-file.md
 */

function summarizeForOllama(inputPath, outputPath) {
  try {
    // Proveri da li je input put validan
    if (!fs.existsSync(inputPath)) {
      console.error(`Error: Path ne postoji: ${inputPath}`);
      process.exit(1);
    }

    const files = fs.readdirSync(inputPath);
    
    if (files.length === 0) {
      console.log('Folder je prazan, stvaranje osnovnog fajla za Ollama...');
      
      // Kreiraj osnovni template fajl za Ollama
      const ollamaTemplate = `# Ollama Context - Generated from AI Journal
  
## Date Generated
${new Date().toISOString()}

## Instructions for Local Model
- You are continuing a project using local Ollama models
- This is a condensed version of cloud AI interactions
- Use Obsidian as your main interface
- Remember to use summarize-for-ollama.js when context becomes too large

## Project Status
- Cloud AI quota management: active
- Local models ready for overflow
- Migration path available via migrate-context.sh

## Recent Topics (fill with actual topics)
[Topic 1]
- Summary of work done here
- Key decisions made

## Next Steps
- Continue local development
- Use Ollama models when ChatGPT/Claude quota expires
- Backup regularly using backup-daily.sh
`;
      
      fs.writeFileSync(outputPath, ollamaTemplate);
      console.log(`Created: ${outputPath}`);
      return outputPath;
    }

    // Ako postoje fajlovi, sažmi ih u jedan komprimirani format
    const contextSummary = [];
    
    files.forEach(file => {
      if (file.endsWith('.md') || file.endsWith('.txt')) {
        try {
          const content = fs.readFileSync(path.join(inputPath, file), 'utf8');
          const lines = content.split('\n').map(l => l.trim()).filter(l => l.length > 0);
          
          // Sažmi svaki fajl na prvu rečenicu ili ključne tačke
          if (lines.length > 10) {
            const firstSentence = lines[0].split('.')[0] + '.';
            contextSummary.push(`[${file}] ${firstSentence}`);
          } else {
            contextSummary.push(content);
          }
        } catch (e) {
          console.error(`Could not read file: ${file}`);
        }
      }
    });

    // Kreiraj output fajl sa kontekstom
    const outputPathDir = path.dirname(outputPath || '/home/rlendvaj/Documents/Default Project/ai-journal-rotation/ai-journal/ollama-local/context.md');
    
    // Ollama prompt template
    const ollamaPrompt = `# AI Journal Context for Local Ollama Models\n\n`;
    
    if (contextSummary.length === 0) {
      ollamaPrompt += `\n**No recent interactions found.**\n\n`;
    } else {
      ollamaPrompt += `\n## Recent Context Topics:\n`;
      contextSummary.forEach(topic => {
        ollamaPrompt += `${topic}\n---\n`;
      });
    }
    
    ollamaPrompt += `\n\n---\n\n# Local Model Usage Instructions\n\n- Continue working in Obsidian using OpenCode\n- Use local models (Llama, Mistral, etc.) when needed\n- Remember this is a condensed version - full details in cloud folders\n`;

    const outputDir = outputPath || '/home/rlendvaj/Documents/Default Project/ai-journal-rotation/ai-journal/ollama-local';
    
    if (!fs.existsSync(outputDir)) {
      fs.mkdirSync(outputDir, { recursive: true });
    }

    fs.writeFileSync(`${outputDir}/context.md`, ollamaPrompt);
    console.log(`Context summarized and saved to: ${outputDir}`);
    
  } catch (error) {
    console.error('Error during summarization:', error.message);
    process.exit(1);
  }
}

// Ako se pokreće kao Node script sa argumentima
if (require.main === module) {
  const args = process.argv.slice(2);
  
  if (args.length >= 1 && args[0].endsWith('.md') || args[0].endsWith('.txt')) {
    // Input je specifičan fajl
    const inputFile = args[0];
    const outputDir = args[1] || '/home/rlendvaj/Documents/Default Project/ai-journal-rotation/ai-journal/chatgpt';
    
    summarizeForOllama(inputFile);
  } else {
    // Input je folder (najčešći slučaj)
    const inputFolder = args[0] || './ai-journal/chatgpt';
    
    summarizeForOllama(inputFolder);
  }
}

module.exports = { summarizeForOllama };

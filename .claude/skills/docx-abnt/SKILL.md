---
name: docx-abnt
description: Exporta o manuscrito revisado em Markdown para Word e gera PDF de conferência com a formatação de trabalho acadêmico.
---

# Exportação para Word

Requer Windows, Microsoft Word para desktop com automação COM, Pandoc e Python. Execute a partir da raiz do projeto. Prepare `trabalho.json` ao lado do manuscrito. Os caminhos são relativos ao JSON.

```json
{
  "fonte": "montagem.md",
  "saida": "exegese.docx",
  "autor": "Seu nome",
  "titulo": "Exegese de uma perícope",
  "ano": 2026,
  "natureza": "Trabalho apresentado à disciplina de Exegese.",
  "instituicao": "Nome da instituição",
  "local": "Cidade"
}
```

```powershell
python .claude/skills/docx-abnt/scripts/gerar.py caminho/trabalho.json
```

Inclua `professor` se desejar identificá-lo na folha de rosto. Use `inicio` para indicar a primeira linha do corpo, `subir_titulos` para mudar o nível dos cabeçalhos, `sumario: false` para omitir o sumário e `secoes_sem_quebra: true` para manter seções primárias na mesma página.

- Notas de rodapé usam números sobrescritos consecutivos, por exemplo `texto¹` e `¹ Texto da nota.` numa linha própria. Outros números sobrescritos também são interpretados como chamadas de notas.
- Use uma seção primária `# REFERÊNCIAS`, com uma linha em branco entre entradas. Para quadros, use `Quadro N – Título` acima da tabela e `Fonte: ...` abaixo.
- Confira o PDF informado pelo script. Verifique capa, rosto, sumário, notas, quebras de quadros e paginação, conforme as exigências da instituição.

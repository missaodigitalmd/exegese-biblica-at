# Exegese bíblica do Antigo Testamento

Agentes e skills em português para conduzir uma exegese do Antigo Testamento no Claude Code. O método vai da escolha da perícope à montagem do trabalho, com análise do hebraico, registro das fontes e revisão em cada etapa.

## Como começar

1. Clone o repositório e abra a pasta no Claude Code.

   ```sh
   git clone https://github.com/missaodigitalmd/exegese-biblica-at.git
   cd exegese-biblica-at
   claude
   ```

2. Separe as fontes que você pode consultar e, se houver, a ementa da disciplina. Para o hebraico e a morfologia, o projeto [Open Scriptures Hebrew Bible](https://github.com/openscriptures/morphhb) oferece arquivos XML por livro. A crítica textual exige acesso a um aparato, como BHQ ou BHS. O agente contextual ajuda a montar o inventário de léxicos, gramáticas, manuais e comentários.
3. Inicie o passo 0 com o comando abaixo. Troque o exemplo pela referência que você vai estudar.

   ```text
   /exegese-at-1-agente-contextual Quero estudar Rute 1.6-18. Comece pelo passo 0 e me ajude a conferir as fontes e planejar a análise.
   ```

As skills ficam em `.claude/skills/` e o subagente revisor em `.claude/agents/`. Ao abrir outra conversa, indique a pasta do trabalho e o passo a retomar. O [ciclo](.claude/skills/exegese-at-1-ciclo/SKILL.md) descreve os arquivos que dão continuidade ao estudo. Consulte a documentação do Claude Code sobre [skills](https://code.claude.com/docs/en/skills) e [subagentes](https://code.claude.com/docs/en/sub-agents).

## Agentes

| Agente | Etapas |
|---|---|
| [Contextual](.claude/skills/exegese-at-1-agente-contextual/SKILL.md) | Inventário de fontes, delimitação, crítica textual, tradução, contexto literário, gênero do livro e contexto histórico. |
| [Textual](.claude/skills/exegese-at-1-agente-textual/SKILL.md) | Morfossintaxe, gênero e estrutura da perícope, ideia exegética e diálogo teológico com comentaristas. |
| [Aplicativo](.claude/skills/exegese-at-1-agente-aplicativo/SKILL.md) | Aplicação da mensagem e esboço homilético. |
| [Editor](.claude/skills/exegese-at-1-agente-editor/SKILL.md) | Montagem, conferência das referências, revisão de cortes e preparação do manuscrito. |
| [Revisor](.claude/agents/exegese-at-1-revisor.md) | Conferência independente de fontes, método, coerência e redação. |

Os quatro agentes de trabalho são invocados como skills. As 12 skills de método também podem ser chamadas pelo nome da pasta. Consulte o agente do bloco para saber quais etapas e arquivos a skill requer.

O pesquisador define as exigências, confere as fontes e decide sobre a interpretação. Use a [skill de escrita acadêmica](.claude/skills/escrita-academica/SKILL.md) durante todo o trabalho. A [exportação para Word](.claude/skills/docx-abnt/SKILL.md) é opcional e requer Windows, Microsoft Word, Pandoc e Python. O manuscrito em Markdown pode ser revisado e entregue separadamente.

O pacote contém as instruções de trabalho e os scripts da skill de exportação. Cada pesquisador fornece seus exemplares, suas anotações e os materiais do curso.

## Licença

Os textos originais, incluindo os prompts, podem ser compartilhados e adaptados com crédito à Missão Digital, sob [CC BY 4.0](LICENSE.md).

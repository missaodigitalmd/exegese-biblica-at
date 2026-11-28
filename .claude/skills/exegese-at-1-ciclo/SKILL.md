---
name: exegese-at-1-ciclo
description: Define o ciclo de pesquisa, redação e revisão de cada passo da exegese do Antigo Testamento. Use ao iniciar, retomar ou revisar qualquer etapa.
---

# Ciclo da exegese do Antigo Testamento

Os agentes contextual, textual, aplicativo e editor carregam esta skill antes de iniciar um passo. O revisor independente está em [.claude/agents](../../agents/exegese-at-1-revisor.md).

## Pasta do trabalho

O pesquisador escolhe a pasta no passo 0. Na ausência de preferência, use `trabalhos/<livro-capitulo-versiculos>/` na raiz. Crie os arquivos à medida que forem usados.

| Arquivo | Conteúdo |
|---|---|
| `obras.md` | Inventário de fontes, edições, prioridades e acesso. |
| `dossie.md` | Referência da perícope, exigências, decisões, dúvidas, fontes e dependências entre passos. |
| `passos/<numero>-<nome>.md` | Rascunho e registro de pesquisa de cada etapa. |
| `proximo-passo.md` | Passo seguinte, arquivos a ler, decisões vigentes e questões abertas. |
| `montagem.md` | Manuscrito final em Markdown. |
| `revisao-final.md` | Achados da revisão da montagem e decisões sobre cada um. |

## Como conduzir um passo

1. Leia o Dossiê, o registro do próximo passo, a [escrita acadêmica](../escrita-academica/SKILL.md), a skill do passo e os textos anteriores de que ele depende.
2. Confirme com o pesquisador o plano, as fontes e as decisões de interpretação antes de redigir. Termine o passo antes de avançar.
3. Consulte primeiro a fonte de método. Se houver ementa ou instruções do professor, use-as para definir o formato. A apostila de Carvalho é uma referência quando o leitor tem acesso. Caso falte, escolha um manual de metodologia disponível e registre a substituição.
4. Organize o rascunho em quatro seções fixas. Use **Texto do passo** para o manuscrito, **Referências do passo** para as obras usadas, **Registro de pesquisa** para a localização de cada evidência e **Revisões** para os achados e as correções.
5. Peça três revisões em série ao subagente `exegese-at-1-revisor`. Em cada rodada, envie o texto atual, as fontes e os achados anteriores. Confira cada achado na fonte antes de aplicar. A partir da segunda rodada, examine também se as correções introduziram problemas. Em ambientes sem subagentes, use conversas separadas com o prompt do revisor e registre como cada revisão foi feita.
6. Releia os passos anteriores e corrija dados afetados pela nova evidência. Registre as mudanças no rascunho e no Dossiê.
7. Atualize o registro do próximo passo. O pesquisador lê e aprova as mudanças que alteram a tese.

## Regras de pesquisa

- Confira texto, tradução e versificação na edição adotada no passo 0. Registre divergências entre edições.
- Página, ano e edição se conferem na obra ou em catálogo bibliográfico. Em edição sem páginas, registre capítulo, seção, verbete ou outro localizador verificável.
- Registre fontes indisponíveis como lacunas. Atribua hipóteses aos autores e indique quando a evidência admite mais de uma leitura.
- A ideia exegética do 2.3 precede a interlocução com os comentaristas no 2.4. A aplicação e o esboço vêm depois.
- A edição final segue as exigências da instituição, quando houver. Confira suas regras sobre uso e declaração de assistência por IA.

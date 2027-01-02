[← 10. Decisões numeradas](10-numbered-decisions.md) · [Todas as lições](README.md) · [12. O mesmo erro →](12-same-mistake-never-twice.md) · [English](../11-project-instructions.md)

# Lição 11: Instruções do projeto: o que você ganha e o que elas custam

**Você colou tudo nas instruções. Agora cada conversa custa mais, e a IA ainda esquece a regra que importa.**

![Uma balança: um cartão fino com regras e um mapa equilibra o custo; quando documentos se empilham nele, a balança desce e o medidor de tokens enche.](../../assets/lessons/pt/11.webp)

## Começar agora: o arquivo que arruma as suas instruções
**[Baixar `arruma-as-minhas-instrucoes.md`](../../files/arruma-as-minhas-instrucoes.md)**: toque no link e depois em **Download raw file** (a seta para baixo, no alto do texto). De graça e sem cadastro.

1. Abra uma conversa nova no Claude e anexe o arquivo.
2. Anexe ou cole as suas instruções, do jeito que estão. Ainda não tem? Conte, sem ordem nenhuma, como você gosta que as coisas sejam feitas.
3. Escreva: **Arruma as minhas instruções com este arquivo.**

O Claude numera cada linha e faz uma pergunta a cada uma: isto vale em toda conversa? O que vale sempre vira uma página de regras. O que vale só às vezes vai para uma ficha, com as suas palavras. No fim ele mostra a conta das linhas, que tem que fechar em zero perdidas, e diz onde pôr: a página nas instruções do seu Projeto, as fichas nos arquivos dele. A conta gratuita do Claude também tem Projetos, [até cinco](https://support.claude.com/en/articles/9517075-what-are-projects).

**O caso do vídeo:** a Tânia e a pousada são de demonstração; a separação foi feita de verdade. De 164 linhas saíram doze regras e cinco fichas, e nenhuma linha se perdeu.

**O que esperar:** a página ajuda muito, mas não garante tudo. O que não pode dar errado, leia antes de mandar. No chat, [os arquivos do Projeto também contam](https://support.claude.com/en/articles/11473015-retrieval-augmented-generation-rag-for-projects) no que o Claude lê em cada conversa: as fichas deixam tudo em ordem, não deixam mais barato.

O resto desta lição mostra como fazer o mesmo num projeto maior, com um arquivo para cada assunto.

## O que você aprende
O que pôr nas instruções de um Projeto do Claude, o que deixar de fora e quanto isso custa.

## O que você ganha
1. Toda conversa do projeto já começa sabendo as regras. Você não cola nada.
2. A IA sabe onde mora cada tipo de fato antes de ler um arquivo sequer.
3. As regras valem de uma conversa para outra e para todas as pessoas do mesmo projeto.

## O que elas custam
As instruções vão junto em toda conversa do projeto. Instrução longa gasta mais tokens (o que você paga por cada pedaço de texto que a IA lê) em toda conversa, usada ou não. Por isso, elas guardam regras e um mapa, nunca o conteúdo.

## Passo a passo
Clique num passo para abrir ou fechar.

<details open>
<summary><b>1. Ponha as regras e o mapa</b></summary>

Quem decide, as regras de toda conversa, a tabela de "onde mora cada coisa", como a conversa começa e como termina.

<details>
<summary>Veja um exemplo</summary>

| O quê | Onde mora |
|---|---|
| decisões | `C:\AI\my-project\decisions.md` |
| o que aconteceu | `C:\AI\my-project\agenda.md` |
| erros e consertos | `C:\AI\troubleshooting.md` |
| como se faz cada tarefa | `C:\AI\processes.md` |

</details>

</details>

<details>
<summary><b>2. Deixe o conteúdo de fora</b></summary>

Fatos, histórico, decisões e passo a passo moram em arquivos que a IA abre quando o assunto aparece.

<details>
<summary>Veja um exemplo</summary>

| Nas instruções | Num arquivo |
|---|---|
| "Antes de perguntar, procure em decisions.md" | as 40 decisões |
| "Qualquer erro: procure primeiro em troubleshooting.md" | os erros |
| "Nada é enviado sem a minha ordem" | a história do porquê |

</details>

</details>

<details>
<summary><b>3. Escreva cada regra uma vez</b></summary>

Regra em dois lugares vai ser mudada em um só. Se as instruções já dizem, os outros arquivos só apontam para elas.

</details>

<details>
<summary><b>4. Mude a versão, com a data</b></summary>

Quando uma regra muda, mude as instruções e ponha a data no alto. A regra antiga sai; a nova não é escrita embaixo dela.

**Evite:** acrescentar "IMPORTANTE" e letra maiúscula. Se tudo é importante, nada é.

</details>

<details>
<summary><b>5. Meça antes de deixar crescer</b></summary>

O começo guiado do kit (kickstart) conta quantos tokens as instruções custam antes de você aprovar. Regra que ninguém usou em um mês é candidata a sair.

</details>

## Ligar em 2 passos
1. Copie [PROJECT_INSTRUCTIONS.md](templates/project/PROJECT_INSTRUCTIONS.md) e preencha o que está entre `< >`: o propósito, quem decide, onde mora cada coisa.
2. Já tem instruções longas? Antes, cole isto no chat:
```markdown
Leia as instruções do meu projeto e separe em duas listas: o que é regra ou mapa, e o que é conteúdo (fatos, histórico, passo a passo). Para cada conteúdo, diga em qual arquivo de C:\AI\ ele deve morar. Me mostre a versão curta antes de mudar qualquer coisa.
```

<details>
<summary><b>Onde ficam as instruções do projeto?</b></summary>

| Ferramenta | Onde colar a linha |
|---|---|
| Projetos do Claude (chat) | nas Instruções do projeto |
| Claude Code | no arquivo `CLAUDE.md`, na pasta principal do projeto |
| Outros agentes que programam | no arquivo `AGENTS.md`, na pasta principal do projeto |

A IA precisa conseguir ler e escrever nos arquivos. O Claude Code consegue. No chat do Claude, ligue uma ferramenta de arquivos (um servidor MCP com acesso a essa pasta).

Sempre o caminho inteiro: a IA que precisa procurar um arquivo pode não achar. Salvou em outra pasta? Escreva esse caminho em todo lugar onde ele aparece (no Mac: `/Users/voce/AI/...`).

</details>

## Modelo para copiar
```markdown
# INSTRUÇÕES DO PROJETO: <projeto> (versão de <data>)
## Propósito               - duas linhas
## Quem é quem             - quem decide, quem executa
## Fonte de verdade        - tabela: decisões -> decisions.md, sessões -> agenda.md, erros -> troubleshooting.md
## Regras de toda conversa
## Começo (Boot)           - o que ler, em ordem
## Fim (Close)             - o que precisa estar em dia antes de a conversa acabar
```
Modelo completo: [`lessons/pt/templates/project/PROJECT_INSTRUCTIONS.md`](templates/project/PROJECT_INSTRUCTIONS.md). Como montar no chat: [docs/claude-chat.md](../../docs/claude-chat.md) (em inglês).

## Está funcionando?
Abra uma conversa nova e pergunte: "Onde moram as minhas decisões, e o que você nunca pode fazer sem a minha ordem?" Ela precisa responder certo, sem abrir nenhum arquivo.

<details>
<summary><b>Se der errado</b></summary>

| O que acontece | O que fazer |
|---|---|
| Ela ignora uma regra | A regra está enterrada ou escrita duas vezes, de jeitos diferentes. Deixe uma frase só, dizendo o que fazer. |
| As instruções não param de crescer | Toda linha nova paga aluguel em toda conversa. Pergunte: é regra ou é conteúdo? |
| Ela não acha os arquivos | O mapa tem nomes sem caminho. Escreva o caminho inteiro, desde `C:\`. |

</details>

---
[← 10. Decisões numeradas](10-numbered-decisions.md) · [Todas as lições](README.md) · [12. O mesmo erro →](12-same-mistake-never-twice.md)

Quer isso funcionando na sua empresa? Fale com a TrustForge: https://t-forge.net/pt/contact/

Parte do [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (licença MIT). Feito na TrustForge Solutions: https://t-forge.net/pt/

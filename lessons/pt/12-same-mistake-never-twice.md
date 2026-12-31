[← 11. Instruções do projeto](11-project-instructions.md) · [Todas as lições](README.md) · [English](../12-same-mistake-never-twice.md)

# Lição 12: O mesmo erro, nunca duas vezes

**O erro que você resolveu no mês passado voltou, e ninguém lembra como foi consertado.**

![Três passos de um processo abrem um espaço, e um passo novo se encaixa entre eles, marcado com o número do erro que o criou: conferir o tamanho, TS-14.](../../assets/lessons/pt/12.webp)

**[Veja o vídeo (em inglês)](https://x.com/trustforgesol/status/2137700754622238838)**

## O que você aprende
Como fazer a própria IA anotar cada erro, ler essa anotação antes de consertar qualquer coisa e transformar cada conserto num passo do processo, para o erro parar de voltar.

## Por que funciona
A maioria dos erros volta, muitas vezes em outro projeto. Com um arquivo só para todos, o conserto achado uma vez é encontrado de novo, em vez de resolvido do zero. O nosso guarda mais de 400 anotações de três projetos.

## Passo a passo
Clique num passo para abrir ou fechar.

<details open>
<summary><b>1. Tenha um arquivo só para todos os projetos</b></summary>

Um arquivo só, `troubleshooting.md`, para todos os projetos. As seções são por tecnologia ou por processo, nunca por projeto.

</details>

<details>
<summary><b>2. Procure nele antes de resolver</b></summary>

Antes de resolver qualquer coisa, a IA procura nele: pelo texto do erro e depois pela família (a ferramenta, o arquivo, o tipo de falha). Um sintoma novo pode ser uma causa antiga.

</details>

<details>
<summary><b>3. Deixe a IA escrever a anotação</b></summary>

Depois de resolver, a própria IA escreve a anotação: sintoma, causa (provada ou suposta), conserto, conferência, o processo em que aconteceu e uma regra que impede o erro de voltar.

</details>

<details>
<summary><b>4. Transforme a regra em passo</b></summary>

A regra vira um passo. A IA põe a prevenção no processo em que o erro aconteceu, com o número da anotação ao lado. Anotação que se procura poupa tempo; passo impede o erro antes de ele acontecer.

</details>

<details>
<summary><b>5. Anote também os erros de processo da IA</b></summary>

Os erros dela mesma (afirmou sem conferir, não leu antes) vão para a última seção. São as anotações mais úteis.

</details>

<details>
<summary><b>6. Ponha a ordem nas instruções</b></summary>

A ordem mora nas instruções do projeto, lidas em toda conversa. O formato mora no arquivo. Você nunca precisa pedir.

</details>

## Ligar em 2 passos
1. Crie uma pasta só para todos os seus projetos, `C:\AI\`, e salve dois arquivos nela: [troubleshooting.md](templates/shared/troubleshooting.md) e [processes.md](templates/shared/processes.md). A linha do passo 2 já vem no alto do primeiro, pronta para copiar.
2. Cole esta linha nas instruções do projeto:
```markdown
Qualquer erro: procure primeiro em C:\AI\troubleshooting.md. Depois do conserto, escreva você mesmo a anotação: sintoma, causa, conserto, conferência, processo, prevenção. Depois ponha a prevenção como um passo desse processo, em C:\AI\processes.md. Não pergunte.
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

## Modelo da anotação
```markdown
### TS-14: o envio falha com "413 too large" (20/01/2026) <!-- MARK_TS_14 -->
- Veio de: site, sessão 12, 20/01/2026
- Processo: publicar um vídeo, passo 3
- Sintoma: o envio para com "413 too large" (grande demais).
- Causa: provada (o limite do servidor é 10 MB; o arquivo tinha 18 MB).
- Conserto: exportar uma cópia mais leve antes de enviar.
- Conferência: o mesmo arquivo subiu depois da mudança.
- Prevenção: conferir o tamanho do arquivo antes de qualquer envio.
```

## Faça virar parte do processo
A prevenção não fica só na anotação. A IA põe no processo a que ela pertence, em `C:\AI\processes.md`:
```markdown
## PROCESSO 7: publicar um vídeo
1. Gravar
2. Exportar
3. Conferir o tamanho do arquivo, no máximo 10 MB (TS-14)
4. Enviar
```
Da próxima vez, a IA segue o processo, e a conferência roda antes do envio. Se alguém perguntar por que esse passo existe, o TS-14 responde.

## Está funcionando?
Provoque o mesmo erro pequeno em dois dias diferentes. Na segunda vez, a IA precisa dizer "este é o TS-14" e ir direto para o conserto.

<details>
<summary><b>Se der errado</b></summary>

| O que acontece | O que fazer |
|---|---|
| Ela conserta o erro e não anota | A ordem não está nas instruções, ou está lá sem o caminho inteiro do arquivo. |
| Ela procura e não acha | Peça que procure também pela família: a ferramenta, o arquivo, o tipo de falha. A mensagem muda; a causa se repete. |
| O mesmo erro volta mesmo assim | A prevenção ficou só na anotação. Ela precisa virar um passo do processo. |

</details>

Arquivos dos modelos: [`lessons/pt/templates/shared/troubleshooting.md`](templates/shared/troubleshooting.md) e [`lessons/pt/templates/shared/processes.md`](templates/shared/processes.md). Habilidade do kit: [`skills/harness-error`](../../skills/harness-error/SKILL.md) (em inglês). Regra 9 do kit: erro é patrimônio ([regras](../../docs/rules.md), em inglês).

---
[← 11. Instruções do projeto](11-project-instructions.md) · [Todas as lições](README.md) · [13. A sua ideia →](13-your-idea-start-to-finish.md)

Quer isso funcionando na sua empresa? Fale com a TrustForge: https://t-forge.net/pt/contact/

Parte do [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (licença MIT). Feito na TrustForge Solutions: https://t-forge.net/pt/

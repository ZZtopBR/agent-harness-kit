[Todas as lições](README.md) · [2. A IA confere a IA →](02-ai-checks-ai.md) · [English](../01-files-not-memory.md)

# Lição 1: A IA esquece. O arquivo lembra.

**Ontem você explicou o projeto inteiro. Hoje a conversa está vazia, e você explica tudo de novo.**

![Um balão de conversa vira pó enquanto cada linha dele já está guardada em cinco gavetas com nome: decisões, agenda, erros, processos e índice.](../../assets/lessons/01.webp)

**[Veja o vídeo (em inglês)](https://x.com/trustforgesol/status/2130264114123706686)**

## O que você aprende
Como parar de explicar o projeto de novo para a IA em toda conversa: ela guarda a própria memória em arquivos de texto simples, no seu disco.

## Por que funciona
A conversa não se lembra da anterior. O arquivo lembra. No projeto de onde este kit saiu, os arquivos guardam 587 decisões em vigor, 462 erros resolvidos e 2.106 caminhos de arquivo num índice só.

## O atalho: o plugin, no Claude Code
Usa o Claude Code? Então não precisa montar nada à mão. No terminal, uma linha de cada vez:

```bash
claude plugin marketplace add ZZtopBR/agent-harness-kit
claude plugin install agent-harness-kit
```

Depois abra o Claude Code na sua pasta de projetos e diga o que você quer fazer. Ele cria os arquivos desta lição e passa a anotar neles. No fim do dia, escreva "Close." No dia seguinte, "Boot."

O plugin é grátis, de código aberto (licença MIT) e sem cadastro. O Claude Code é o do seu plano do Claude. Usa outra ferramenta, ou quer entender o que o plugin faz? Siga o passo a passo.

## Passo a passo
Clique num passo para abrir ou fechar.

<details open>
<summary><b>1. Crie um lugar só para o projeto</b></summary>

Uma pasta para tudo o que a IA precisa lembrar, `C:\AI\`, e dentro dela uma pasta para cada projeto. O que serve para todos fica em cima; o que é de um projeto só fica na pasta dele.

<details>
<summary>Veja um exemplo</summary>

```text
C:\AI\
  index.md             onde está cada arquivo
  processes.md         como se faz cada tarefa
  troubleshooting.md   cada erro e o conserto dele
  my-project\
    agenda.md          o que aconteceu, em ordem
    decisions.md       o que você decidiu
    resume.md          onde retomar da próxima vez
```
Troque `my-project` pelo nome do seu projeto. Os arquivos têm nome em inglês porque são os mesmos nas duas línguas do kit; o que se escreve dentro deles é em português.

</details>

</details>

<details>
<summary><b>2. Dê uma função para cada arquivo</b></summary>

| Arquivo | O que entra | Quando a IA abre |
|---|---|---|
| `agenda.md` | o que aconteceu, com a hora e as suas palavras | no começo de toda conversa, só o fim dele |
| `decisions.md` | o que você decidiu, com número | antes de perguntar qualquer coisa a você |
| `troubleshooting.md` | os erros, com a causa e o conserto | antes de consertar qualquer coisa |
| `processes.md` | como se faz cada tarefa, passo a passo | antes de fazer a tarefa |
| `index.md` | o caminho de cada arquivo | antes de procurar um arquivo |

**Evite:** um `notas.md` gigante com tudo dentro. A IA teria de ler tudo para achar uma linha.

</details>

<details>
<summary><b>3. Comece toda conversa com uma palavra: "Boot."</b></summary>

A IA lê o arquivo de retomada, o fim da agenda e o plano em aberto, e conta em poucas linhas onde vocês pararam. Só então o trabalho começa.

"Boot." é só uma senha combinada entre você e ela, a palavra que se usa para ligar o computador. Pode trocar por outra, desde que troque também na linha das instruções.

**Evite:** mandar ler todos os arquivos. Gasta tokens (o que você paga por cada pedaço de texto que a IA lê) e esconde o que importa hoje.

</details>

<details>
<summary><b>4. Anote na hora, e não no fim</b></summary>

Decisão, correção ou erro vai para a agenda no momento em que acontece, com a hora e as suas palavras entre aspas. Se a conversa fechar no meio, nada se perde.

<details>
<summary>Veja um exemplo</summary>

```markdown
### 15/01/2026 10:42 - sessão 12
- Dono, 10:42: "Usa o layout azul, não o verde."
- Feito: topo refeito no layout azul; testes passaram (14).
- Em aberto: o rodapé ainda está no layout antigo.
```

</details>

</details>

<details>
<summary><b>5. Feche toda conversa</b></summary>

Uma palavra de novo: "Close." (fechar). A IA põe a agenda em dia, numera as decisões e escreve um bilhete curto para a próxima conversa.

<details>
<summary>Veja um exemplo</summary>

```markdown
# RETOMADA - 15/01/2026 18:10
## Onde paramos
Topo pronto no layout azul. O rodapé ainda está no antigo.
## Pendente
1. Rodapé no layout azul.
2. Arquivo da logo, esperando o dono.
## Ler primeiro na próxima vez
- C:\AI\my-project\agenda.md, sessão 12
```

</details>

</details>

## Ligar em 2 passos
1. Crie `C:\AI\my-project\` e salve os modelos. Na pasta do projeto: [agenda.md](templates/project/agenda.md), [decisions.md](templates/project/decisions.md) e [resume.md](templates/project/resume.md). Em `C:\AI\`: [index.md](templates/shared/index.md), [processes.md](templates/shared/processes.md) e [troubleshooting.md](templates/shared/troubleshooting.md).
2. Cole isto nas instruções do projeto:
```markdown
Sua memória fica em C:\AI\my-project\. Quando eu disser "Boot.", leia resume.md e o fim de agenda.md e me diga em cinco linhas onde paramos. Escreva em agenda.md na hora em que as coisas acontecem, com o horário e as minhas palavras entre aspas. Quando eu disser "Close.", atualize agenda.md e decisions.md e reescreva resume.md.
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
# agenda.md
### 15/01/2026 10:42 - sessão 12
- Dono, 10:42: "Usa o layout azul, não o verde."
- Feito: topo refeito no layout azul; testes passaram (14).
- Em aberto: o rodapé ainda está no layout antigo.
```
Todos os modelos em português: [`lessons/pt/templates/`](templates/). Para instalar o kit inteiro de uma vez: [README](../../README.md) (em inglês).

## Está funcionando?
Abra uma conversa nova no projeto e escreva só "Boot." Se a IA contar algo que você disse ontem, sem você repetir, está funcionando.

<details>
<summary><b>Se der errado</b></summary>

| O que acontece | O que fazer |
|---|---|
| Ela diz que não consegue abrir o arquivo | A conversa não tem ferramenta de arquivos. Ligue uma com acesso a `C:\AI\`, ou use o Claude Code. |
| A agenda ficou enorme e demora a ler | Ela só precisa ler o fim. Passe os meses antigos para outro arquivo e deixe o caminho no `index.md`. |
| Ela escreve um resumo, e não o que você disse | Peça as suas palavras entre aspas, com a hora. O resumo perde o detalhe que vai fazer falta. |
| Ela esquece de anotar | Diga "Close." antes de sair. A ordem precisa estar nas instruções, e não na conversa. |

</details>

---
[Todas as lições](README.md) · [2. A IA confere a IA →](02-ai-checks-ai.md)

Quer isso funcionando na sua empresa? Fale com a TrustForge: https://t-forge.net/pt/contact/

Parte do [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (licença MIT). Feito na TrustForge Solutions: https://t-forge.net/pt/

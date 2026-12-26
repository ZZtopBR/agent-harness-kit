[← 7. A caixa de entrada](07-ai-does-the-boring-part.md) · [Todas as lições](README.md) · [9. Horas de vídeo →](09-ai-listens-for-you.md) · [English](../08-ai-audits-the-delivery.md)

# Lição 8: A IA confere o que foi entregue de verdade

**O documento diz uma coisa. O servidor roda outra. Ninguém percebeu.**

![O contorno do que foi prometido desliza por cima do que foi construído, e seis blocos acendem onde os dois não combinam.](../../assets/lessons/pt/08.webp)

**[Veja o vídeo (em inglês)](https://x.com/trustforgesol/status/2130407031156707659)**

## O que você aprende
Como usar a IA para comparar o que o documento prometeu com o que existe de verdade nos servidores e no código.

## Por que funciona
Ninguém lê o documento, o quadro de tarefas, os servidores e os repositórios de uma sentada. A IA lê. Numa conferência, ela descobriu que o banco de dados em uso era diferente do documento em seis serviços.

## Passo a passo
Clique num passo para abrir ou fechar.

<details open>
<summary><b>1. Dê acesso de leitura às quatro fontes</b></summary>

O documento do que foi pedido, o quadro de tarefas, os servidores e os repositórios (onde mora o código). Só leitura: conferência que pode mudar as coisas já não é conferência.

</details>

<details>
<summary><b>2. Peça o inventário de cada fonte</b></summary>

Separados, cada fato com o lugar onde foi lido. O que o documento pede, o que o quadro diz que terminou, o que está rodando, o que está no código.

**Evite:** ir direto para "o que está faltando?". Sem as quatro listas, a IA compara o que ela acha que lembra.

</details>

<details>
<summary><b>3. Peça a tabela das diferenças</b></summary>

Prometido, encontrado, prova. Uma linha para cada diferença, e nada sobre o que combina.

<details>
<summary>Veja um exemplo</summary>

```markdown
| Item | O documento diz | Encontrado | Prova |
|------|-----------------|------------|-------|
| banco do serviço de pedidos | PostgreSQL | MongoDB | config/orders.yaml, linha 12 |
```

</details>

</details>

<details>
<summary><b>4. Sem prova, sem linha</b></summary>

Toda linha leva a sua prova: o arquivo e a linha, o resultado de um comando, um link. Qualquer pessoa da equipe abre e vê a mesma coisa.

</details>

<details>
<summary><b>5. Decida o que cada diferença quer dizer</b></summary>

Essa parte é sua. A diferença pode ser um erro, uma mudança combinada em reunião ou um documento que envelheceu. A IA não julga a intenção.

</details>

<details>
<summary><b>6. Guarde num arquivo só de situação</b></summary>

Dentro do repositório (por exemplo, `project_status.md`), com data e com um dono para cada linha aberta. Ele é atualizado toda vez que a conferência roda.

<details>
<summary>Veja um exemplo</summary>

```markdown
# Situação do projeto (atualizado em 08/12/2026)
| Item | Situação | Dono | Prova | Atualizado |
|------|----------|------|-------|------------|
| tela de relatório | nunca foi feita | Ana | não existe a rota /reports na tela | 08/12/2026 |
| avisos por e-mail | errado | Bruno | manda ao criar; o documento diz ao aprovar | 08/12/2026 |
```

</details>

</details>

<details>
<summary><b>7. Faça a IA de cada colega ler esse arquivo</b></summary>

Antes de qualquer trabalho começar. Assim, cada pessoa e cada IA parte do mesmo retrato.

</details>

## Ligar em 2 passos
1. Cole isto no chat da IA que tem acesso às quatro fontes:
```markdown
Confira a entrega, só lendo. Primeiro faça quatro inventários separados: documento do que foi pedido, quadro de tarefas, servidores e repositórios, dizendo onde leu cada fato. Depois me dê uma tabela só com as diferenças: item, prometido, encontrado, prova. Sem prova, sem linha. Não julgue o motivo. Salve como project_status.md, com a data e um dono para cada linha aberta.
```
2. Cole isto nas instruções do projeto de cada pessoa da equipe:
```markdown
Antes de qualquer tarefa, leia project_status.md e me diga a qual linha aberta a minha tarefa pertence.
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
A tabela das diferenças:
```markdown
| Item | O documento diz | Encontrado | Prova |
|------|-----------------|------------|-------|
| banco do serviço de pedidos | PostgreSQL | MongoDB | config/orders.yaml, linha 12 |
```
O arquivo de situação que a IA de cada colega lê:
```markdown
# Situação do projeto (atualizado em 08/12/2026)
| Item | Situação | Dono | Prova | Atualizado |
|------|----------|------|-------|------------|
| tela de relatório | nunca foi feita | Ana | não existe a rota /reports na tela | 08/12/2026 |
| avisos por e-mail | errado | Bruno | manda ao criar; o documento diz ao aprovar | 08/12/2026 |
```

## Está funcionando?
Escolha três linhas da tabela e abra a prova de cada uma. Se as três levarem ao que a linha diz, confie na tabela. Se uma não levar, a IA volta para o inventário.

<details>
<summary><b>Se der errado</b></summary>

| O que acontece | O que fazer |
|---|---|
| A tabela tem cinquenta linhas | Agrupe pelo que trava o cliente primeiro. O resto espera a próxima conferência. |
| Alguém se sente acusado | A tabela diz o que foi encontrado, e não de quem é a culpa. Deixe o dono da linha escrever o que aconteceu. |
| O arquivo ficou velho | Ponha a conferência no calendário. Arquivo de situação com data do mês passado já não diz a situação. |

</details>

---
[← 7. A caixa de entrada](07-ai-does-the-boring-part.md) · [Todas as lições](README.md) · [9. Horas de vídeo →](09-ai-listens-for-you.md)

Quer isso funcionando na sua empresa? Fale com a TrustForge: https://t-forge.net/pt/contact/

Parte do [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (licença MIT). Feito na TrustForge Solutions: https://t-forge.net/pt/

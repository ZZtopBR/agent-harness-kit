[← 4. Mãos, com ordem](04-hands-for-the-ai.md) · [Todas as lições](README.md) · [6. Sem inventar →](06-ai-that-does-not-invent.md) · [English](../05-ai-writes-and-tests.md)

# Lição 5: A IA escreve o código e roda os testes antes de entregar

**"Agora deve funcionar." Você roda, e não funciona.**

![Um painel de luzes de teste vai se acendendo; uma fica apagada, é consertada, e o contador fecha em 970 de 970.](../../assets/lessons/05.webp)

**[Veja o vídeo (em inglês)](https://x.com/trustforgesol/status/2138063145557963037)**

## O que você aprende
Como fazer a IA provar o próprio código antes de dizer "pronto", e como fazer isso no chat do Claude, sem usar o terminal.

## Por que funciona
Código de IA que parece certo é barato; código de IA que passou nos testes vale alguma coisa. Num produto nosso, nada sai antes de 970 testes passarem.

## Passo a passo
Clique num passo para abrir ou fechar.

<details open>
<summary><b>1. Peça o teste junto com a mudança</b></summary>

No mesmo pedido. "Teste depois" nunca chega, e o teste escrito no fim costuma concordar com o que o código já faz.

<details>
<summary>Veja um exemplo</summary>

```text
Conserte o total da nota quando há desconto. Escreva o teste primeiro:
100,00 com 10% de desconto precisa dar 90,00. Ele tem de falhar agora e passar depois do conserto.
```

</details>

</details>

<details>
<summary><b>2. Faça a IA rodar os testes e colar o resultado</b></summary>

Ela mesma roda e cola as últimas linhas, do jeito que saíram. "Deve passar" não é resultado.

<details>
<summary>Veja um exemplo</summary>

```text
$ python -m pytest -q
....................................                      [100%]
36 passed in 2.14s
```

</details>

</details>

<details>
<summary><b>3. Conserte o código, nunca o teste</b></summary>

Teste que falha é boa notícia: achou o problema antes do seu cliente. A IA muda o código. Se ela acha que o teste está errado, para e pergunta.

**Evite:** teste apagado, teste pulado ou valor esperado trocado para combinar com a resposta errada. Peça a lista dos arquivos de teste que mudaram.

</details>

<details>
<summary><b>4. Teste contra um dublê, nunca de verdade</b></summary>

Tudo que toca o mundo lá fora, como publicação, e-mail ou pagamento, é testado contra um dublê. Nada de verdade sai num teste.

<details>
<summary>Veja um exemplo</summary>

```python
def test_o_post_sai_uma_vez_so():
    enviados = []                   # o dublê: uma lista no lugar da internet
    fila = Fila(publicar=enviados.append)
    fila.por("Olá")
    fila.rodar()
    fila.rodar()
    assert enviados == ["Olá"]
```

</details>

</details>

<details>
<summary><b>5. Feche com commit, data e contagem</b></summary>

A mudança termina num commit (o registro da mudança no código) que diz o que foi feito, quando e quantos testes passaram. Se algo quebrar depois, você sabe até que dia funcionava.

</details>

## Ligar em 2 passos
1. Descubra o comando que roda os seus testes (em Python, quase sempre `python -m pytest -q`). Ainda não tem teste? Peça à IA o primeiro, para a parte que mais doeria se quebrasse.
2. Cole isto nas instruções do projeto, com o seu comando:
```markdown
Antes de dizer que está pronto: 1) escreva ou atualize o teste desta mudança; 2) rode python -m pytest -q e cole as últimas linhas do resultado; 3) se algo falhar, conserte o código, nunca o teste, e rode de novo; 4) faça o commit com a data de hoje e o número de testes que passaram. Em teste, nada de verdade é enviado.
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
Antes de dizer que está pronto:
1. Escreva ou atualize o teste desta mudança.
2. Rode o arquivo de testes inteiro e cole as últimas linhas do resultado.
3. Se algo falhar, conserte o código e rode de novo.
4. Faça o commit com a data de hoje e o número de testes que passaram.
```

## No chat, em vez do terminal
A maioria faz isso com o Claude Code num terminal. O mesmo ciclo funciona no chat do Claude (na web ou no computador): as instruções do projeto levam as regras, uma pasta ligada guarda os arquivos e ferramentas no seu PC rodam os comandos. O preço: as instruções vão junto em toda conversa, e por isso custam tokens. O ganho: toda conversa já começa sabendo as regras. Veja a [lição 11](11-project-instructions.md) e o guia [docs/claude-chat.md](../../docs/claude-chat.md) (em inglês).

## Está funcionando?
Peça uma mudança pequena e espere. A resposta precisa chegar já com o resultado dos testes dentro, sem você pedir.

<details>
<summary><b>Se der errado</b></summary>

| O que acontece | O que fazer |
|---|---|
| Ela diz que os testes passaram, sem mostrar o resultado | Peça as últimas linhas, coladas. Sem resultado, não está pronto. |
| Os testes demoram demais | Durante o trabalho, ela roda só os daquela mudança. O conjunto inteiro roda uma vez, antes do commit. |
| Tudo passa e o aplicativo está quebrado | Os testes cobrem o código, e não a tela. Junte a conferência da [lição 2](02-ai-checks-ai.md). |

</details>

---
[← 4. Mãos, com ordem](04-hands-for-the-ai.md) · [Todas as lições](README.md) · [6. Sem inventar →](06-ai-that-does-not-invent.md)

Quer isso funcionando na sua empresa? Fale com a TrustForge: https://t-forge.net/pt/contact/

Parte do [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (licença MIT). Feito na TrustForge Solutions: https://t-forge.net/pt/

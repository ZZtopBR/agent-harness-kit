[← 1. Arquivos que lembram](01-files-not-memory.md) · [Todas as lições](README.md) · [3. Ler o design →](03-ai-reads-the-design.md) · [English](../02-ai-checks-ai.md)

# Lição 2: Deixe a IA conferir o trabalho da IA antes de você

**A IA diz que está pronto. Você abre a tela e o botão não faz nada.**

![Telas passam numa esteira embaixo de um leitor: as boas ganham um visto, a quebrada é tirada da linha e mandada de volta.](../../assets/lessons/pt/02.webp)

## Começar agora: o arquivo que ensina o Claude a testar
**[Baixar `testa-o-meu-site.md`](../../files/testa-o-meu-site.md)**: toque no link e depois em **Download raw file** (a seta para baixo, no alto do texto). De graça e sem cadastro.

1. Abra uma conversa nova no Claude e anexe o arquivo.
2. Anexe também a sua página. Ainda não tem? Diga em uma frase a página que você quer.
3. Escreva: **Testa o meu site com este arquivo.**

O Claude escreve vinte coisas que têm que funcionar, abre a página em tamanho de celular, testa uma por uma, conserta o que falhou e testa as vinte de novo. A lista da Barbearia do Nilo, o caso do vídeo, está no arquivo, como exemplo.

**O que esperar:** o Claude testa o que está na lista; leia a lista e acrescente o que o seu cliente mais usa. Se o seu Claude não tiver um navegador para abrir a página, ele avisa e entrega a lista curta do que conferir no seu celular.

O resto desta lição mostra como fazer o mesmo num projeto maior, com programa e equipe.

## O que você aprende
Um ciclo de conferência em que a IA abre e confere cada tela que montou antes de uma pessoa olhar.

## Por que funciona
A parte cara é o tempo de quem confere. Numa entrega, esse ciclo resolveu mais de 300 itens em 7 rodadas: cada conserto voltou com o registro da mudança no código (o commit), um teste e uma foto da tela.

## Passo a passo
Clique num passo para abrir ou fechar.

<details open>
<summary><b>1. Escreva a lista do que tem de funcionar, com número</b></summary>

Uma linha para cada coisa que precisa funcionar, uma conferência por linha, escrita antes de construir. Diga o que a pessoa vê na tela, e não o que o código deveria fazer.

<details>
<summary>Veja um exemplo</summary>

| Vago demais | Dá para conferir |
|---|---|
| O login funciona | Com a senha errada, a tela mostra "Senha errada" e o e-mail digitado continua lá |
| O formulário é validado | O botão Salvar fica apagado enquanto o e-mail não tiver @ |
| Fica bom no celular | Numa tela de 360 px de largura, nenhum texto é cortado e nada escorrega para o lado |

</details>

</details>

<details>
<summary><b>2. Faça a IA abrir cada tela</b></summary>

Num navegador ou num celular simulado, como uma pessoa faria: ela abre a tela, faz o que o item diz, compara e tira uma foto da tela.

**Evite:** aceitar conferência feita só lendo o código. O código pode parecer certo e a tela estar quebrada.

</details>

<details>
<summary><b>3. Aceite só duas respostas: passou ou falhou</b></summary>

Todo item recebe "passou" ou "falhou", com o que a IA viu. "Deve funcionar" e "parece bom" não são resposta.

<details>
<summary>Veja um exemplo</summary>

```text
17  falhou  Salvar está aceso com o e-mail vazio. Esperado: apagado.
18  passou  A mensagem "Salvo" aparece e some depois de 3 segundos.
```

</details>

</details>

<details>
<summary><b>4. Feche o conserto com três provas</b></summary>

O commit, o teste que cobre o conserto e a foto da tela depois. Se faltar uma das três, o item continua aberto.

**Evite:** conferir só o item consertado. Depois de um conserto, a IA passa de novo por todos os itens daquela tela.

</details>

<details>
<summary><b>5. Olhe as falhas e confira algumas aprovadas</b></summary>

Só agora a lista chega a você. Leia o que falhou, abra ao acaso alguns dos que passaram e compare com as fotos.

</details>

## Ligar em 2 passos
1. Salve a tabela abaixo como `C:\AI\my-project\acceptance.md` (a lista do que precisa funcionar), com uma linha para cada coisa.
2. Cole isto nas instruções do projeto:
```markdown
Antes de me dizer que uma tela está pronta, abra a tela e confira cada item de C:\AI\my-project\acceptance.md. Tire uma foto da tela e responda só passou ou falhou, com o que você viu. Conserto só está feito com o commit, o teste e a foto de depois. Depois me mostre primeiro as falhas.
```
A IA precisa de um jeito de ver a tela: uma ferramenta de navegador (por exemplo, o servidor MCP do Playwright) ou, para aplicativo de celular, um emulador (um celular simulado no computador).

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
| # | Item | Resultado | Commit | Teste | Foto da tela |
|---|------|-----------|--------|-------|--------------|
| 17 | O botão Salvar fica apagado enquanto o formulário tem erro | passou | a1b2c3d | test_form_17 | fotos/17_depois.png |
```

## Está funcionando?
Estrague uma coisa de propósito, como o texto de um botão, e peça a conferência. A IA precisa achar, dizer qual item falhou e mostrar a foto.

<details>
<summary><b>Se der errado</b></summary>

| O que acontece | O que fazer |
|---|---|
| Tudo passa de primeira | Os itens estão vagos, ou ela não abriu a tela. Peça a foto de um item escolhido por você. |
| Ela conserta o item 17 e quebra o 9 | Depois de cada conserto, ela confere a tela inteira de novo, e não só o item. |
| A lista não acaba nunca | Confira primeiro o que o cliente toca: entrar, pagar, salvar. O resto fica para a próxima rodada. |

</details>

Regra 6 do kit: conferir antes e depois. Uma ferramenta que responde "200 OK" ainda não provou nada ([regras](../../docs/rules.md), em inglês).

---
[← 1. Arquivos que lembram](01-files-not-memory.md) · [Todas as lições](README.md) · [3. Ler o design →](03-ai-reads-the-design.md)

Quer isso funcionando na sua empresa? Fale com a TrustForge: https://t-forge.net/pt/contact/

Parte do [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (licença MIT). Feito na TrustForge Solutions: https://t-forge.net/pt/

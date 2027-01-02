[← 2. A IA confere a IA](02-ai-checks-ai.md) · [Todas as lições](README.md) · [4. Mãos, com ordem →](04-hands-for-the-ai.md) · [English](../03-ai-reads-the-design.md)

# Lição 3: Faça a IA ler o arquivo do design, e não uma foto dele

**Você manda uma foto da tela. A IA monta o que ela acha que viu.**

![Um feixe de luz varre seis telas escuras e transforma cada uma em contornos com nome; o contador mostra 3 no documento e 6 no design.](../../assets/lessons/pt/03.webp)

## Começar agora: o arquivo que transforma o seu rabisco em página
**[Baixar `rabisco-vira-pagina.md`](../../files/rabisco-vira-pagina.md)**: toque no link e depois em **Download raw file** (a seta para baixo, no alto do texto). De graça e sem cadastro.

1. Desenhe a sua página num papel: textos, preços, botões, desenhos. Tire uma foto de cima, com luz.
2. Abra uma conversa nova no Claude e anexe a foto e o arquivo.
3. Escreva: **Vira página.**

O Claude numera tudo que está no papel, pergunta o que não conseguiu ler, espera o seu ok e só então monta. No fim ele conta de novo: no papel e na página tem que dar o mesmo número.

**O caso do vídeo:** a Nina, a sorveteria e o guardanapo são de demonstração; a leitura e a página foram feitas de verdade. Dezenove coisas no papel, dezenove na página, e um preço coberto por uma gota que o Claude perguntou em vez de chutar.

**O que esperar:** confira a lista com o papel antes de dizer ok, porque ele pode ler uma letra errada. A página sai também na conta gratuita. Para mandar por link a outras pessoas, hoje o Claude [pede plano pago](https://support.claude.com/en/articles/9547008-publish-and-share-artifacts); na gratuita, baixe a página em arquivo HTML e ponha no seu site.

O resto desta lição é para quem já tem o design pronto num programa, como o Figma. Aí a foto não serve: a IA lê o arquivo do design como dados. A ideia é a mesma: primeiro a lista, depois a página.

## O que você aprende
Como fazer a IA ler um arquivo de design como dados (telas, nomes, componentes) e avisar onde ele está diferente do que foi pedido.

## Por que funciona
A foto esconde os nomes e a estrutura. Lido como dados, um arquivo de design com 911 telas foi mapeado inteiro; 630 telas com nome ruim ganharam nome certo, e uma contagem do documento (3) era 6 no design.

## Passo a passo
Clique num passo para abrir ou fechar.

<details open>
<summary><b>1. Leia o design como lista</b></summary>

Pela ligação de dados do programa de design (a API) ou por um plugin, e não como imagem. O que você quer é uma lista: página, nome da tela, tamanho, textos e componentes usados.

<details>
<summary>Veja um exemplo</summary>

```markdown
| Página | Tela | Tamanho | Textos | Botões |
|---|---|---|---|---|
| Boas-vindas | Boas-vindas/Passo 1 | 390 x 844 | 6 | 1 |
| Boas-vindas | Boas-vindas/Passo 2 | 390 x 844 | 5 | 2 |
```

</details>

</details>

<details>
<summary><b>2. Peça primeiro o inventário, sem opinião</b></summary>

"O que existe aqui?" vem antes de "o que está errado?". Quantas telas, em quais páginas, com quais nomes. Confira a contagem antes de confiar no resto.

**Evite:** pedir tudo de uma vez. Opinião dada antes da contagem esconde as telas que ela não leu.

</details>

<details>
<summary><b>3. Compare com o que foi pedido</b></summary>

A IA põe o inventário ao lado do documento e lista só as diferenças, cada uma com o nome da tela.

<details>
<summary>Veja um exemplo</summary>

```markdown
| Tela no documento | Tela no design | Diferença |
|---|---|---|
| Boas-vindas (3 passos) | Boas-vindas/Passo 1 a 6 | o documento diz 3, o design tem 6 |
```

</details>

</details>

<details>
<summary><b>4. Acerte os nomes antes de construir</b></summary>

"Frame 482" não diz nada. "Boas-vindas/Passo 3" diz onde ela mora. O código herda os nomes, por isso eles se acertam no design, antes da primeira linha.

</details>

<details>
<summary><b>5. Compare de novo quando o design mudar</b></summary>

Guarde cada inventário com a data. Quando o designer mexer no arquivo, a IA compara a lista nova com a antiga e conta só o que entrou, saiu ou mudou.

</details>

## Ligar em 2 passos
1. Pegue o design como dados. No Figma, use o [figma-mapper](https://github.com/ZZtopBR/figma-mapper): ele escreve um arquivo JSON por página, com as telas, os textos e as ligações entre elas. Salve em `C:\AI\my-project\design\`, e o documento do que foi pedido em `C:\AI\my-project\specification.md`.
2. Cole isto no chat, com os seus caminhos:
```markdown
Leia o design em C:\AI\my-project\design\ como dados. Primeiro me dê o inventário: páginas, telas e nomes, com a contagem. Sem opinião ainda. Depois compare com C:\AI\my-project\specification.md e liste só as diferenças: o que o documento pede, o que o design tem e o nome da tela.
```

## Modelo para copiar
```markdown
| Tela no documento | Tela no design | Diferença |
|-------------------|----------------|-----------|
| Boas-vindas (3 passos) | Boas-vindas/Passo 1 a 6 | o documento diz 3, o design tem 6 |
```

## Está funcionando?
Conte você mesmo as telas de uma página e compare com o inventário. Se o número bater, dá para confiar no resto da lista. Se não bater, a IA não leu tudo.

<details>
<summary><b>Se der errado</b></summary>

| O que acontece | O que fazer |
|---|---|
| Ela descreve as telas em vez de listar | Está olhando imagens. Dê a ela os dados exportados, e não fotos. |
| A lista para no meio | O arquivo é grande demais para uma leitura. Vá página por página e peça a contagem no fim de cada uma. |
| Tudo aparece como diferença | Os nomes do design e do documento não combinam. Faça primeiro o passo dos nomes. |

</details>

Ferramenta: https://github.com/ZZtopBR/figma-mapper

---
[← 2. A IA confere a IA](02-ai-checks-ai.md) · [Todas as lições](README.md) · [4. Mãos, com ordem →](04-hands-for-the-ai.md)

Quer isso funcionando na sua empresa? Fale com a TrustForge: https://t-forge.net/pt/contact/

Parte do [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (licença MIT). Feito na TrustForge Solutions: https://t-forge.net/pt/

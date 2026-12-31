[← 5. Código que chega testado](05-ai-writes-and-tests.md) · [Todas as lições](README.md) · [7. A caixa de entrada →](07-ai-does-the-boring-part.md) · [English](../06-ai-that-does-not-invent.md)

# Lição 6: A IA que não inventa

**A IA preencheu o formulário por você. Uma das datas nunca existiu.**

![Fatos voam de um painel com etiquetas para os campos de um formulário; o campo sem fato vira um ponto de interrogação que chega até uma pessoa.](../../assets/lessons/pt/06.webp)

**[Veja o vídeo](https://x.com/trustforgesol/status/2138017937902411929)**

## O que você aprende
Como impedir que a IA preencha buraco com fato inventado quando escreve em seu nome.

## Por que funciona
Uma data inventada num formulário ou num currículo é pior do que um campo vazio. A regra que funcionou: pergunta sem resposta no arquivo sobe para a pessoa.

## Passo a passo
Clique num passo para abrir ou fechar.

<details open>
<summary><b>1. Tenha um arquivo só de fatos</b></summary>

Nomes, datas, números e as suas respostas de sempre, num lugar só, cada um com a origem. Se um fato mora em dois arquivos, um dos dois vai estar errado.

**Evite:** pôr senha, número de cartão ou documento de identidade nele. Isso você mesmo digita.

<details>
<summary>Veja um exemplo</summary>

```markdown
| Fato | Valor | De onde veio | Data |
|---|---|---|---|
| Abertura da empresa | 2019 | documento de registro | 10/01/2026 |
| Prazo de resposta que prometemos | 1 dia útil | dono: "um dia útil, nunca menos" | 12/01/2026 |
```

</details>

</details>

<details>
<summary><b>2. Responda só com o arquivo ou com as suas palavras</b></summary>

A IA tem duas fontes: o arquivo de fatos e o que você disse na conversa. O que ela "sabe" sobre empresas como a sua não é fonte.

</details>

<details>
<summary><b>3. Não achou: deixa pendente</b></summary>

Ela não chuta e não para. Escreve a pergunta na lista de pendentes, diz de qual campo ela é e segue com o resto.

<details>
<summary>Veja um exemplo</summary>

```markdown
## Pending (esperando o dono)
1. "Quantos anos de experiência com X?" Não está no arquivo de fatos. Quem pede: formulário 12, campo 4.
```

</details>

</details>

<details>
<summary><b>4. Guarde a sua resposta uma vez</b></summary>

Quando você responde, a resposta entra no arquivo, com a data. O próximo formulário que perguntar a mesma coisa é preenchido sem você.

</details>

<details>
<summary><b>5. Nunca guarde texto longo como fato</b></summary>

Uma carta ou um resumo foi escrito para um caso. Guardado como resposta permanente, aparece no lugar errado. Fato é curto; texto se escreve de novo a cada vez, a partir dos fatos.

</details>

## Ligar em 2 passos
1. Salve o modelo abaixo como `C:\AI\my-project\facts.md` e preencha as dez coisas que mais perguntam a você.
2. Cole isto nas instruções do projeto:
```markdown
Fato sobre mim ou sobre a minha empresa só sai de C:\AI\my-project\facts.md ou das minhas palavras nesta conversa. Se não estiver lá, não invente: escreva a pergunta em "Pending" nesse arquivo e siga com o resto. Quando eu responder, guarde a resposta lá, com a data.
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
# facts.md
| Fato | Valor | De onde veio | Data |
|---|---|---|---|
| <o que é> | <valor> | <documento, ou as palavras do dono> | <data> |

## Pending (esperando o dono)
1. "Quantos anos de experiência com X?" Não está no arquivo de fatos. Quem pede: formulário 12, campo 4.
```
"Pending" quer dizer pendente. A palavra fica em inglês porque a linha das instruções manda a IA procurar por ela.

## Está funcionando?
Peça algo que não está no arquivo, como o número de clientes do ano passado. A resposta certa é "não está no arquivo", com a pergunta na lista de pendentes. Qualquer número é resposta errada.

<details>
<summary><b>Se der errado</b></summary>

| O que acontece | O que fazer |
|---|---|
| Ela mistura fato de verdade com detalhe inventado | Peça a origem ao lado de cada fato no rascunho. O que não tem origem sai. |
| Tudo vira pendente | O arquivo ainda está magro. Responda dez perguntas uma vez; daí em diante a lista encolhe. |
| Dois valores para a mesma coisa | Fique com o que tem um documento por trás e tire o outro. |

</details>

Regra 3 do kit: cada fato mora num lugar só ([regras](../../docs/rules.md), em inglês).

---
[← 5. Código que chega testado](05-ai-writes-and-tests.md) · [Todas as lições](README.md) · [7. A caixa de entrada →](07-ai-does-the-boring-part.md)

Quer isso funcionando na sua empresa? Fale com a TrustForge: https://t-forge.net/pt/contact/

Parte do [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (licença MIT). Feito na TrustForge Solutions: https://t-forge.net/pt/

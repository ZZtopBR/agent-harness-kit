[← 12. O mesmo erro, nunca duas vezes](12-same-mistake-never-twice.md) · [Todas as lições](README.md) · [English](../13-your-idea-start-to-finish.md)

# Lição 13: A sua ideia, do começo ao fim, no chat do Claude

**Você conta a ideia em uma frase. O Claude mostra o plano, espera o seu ok e vai guiando até ficar pronto.**

![Pedaços saem de uma nuvem de pensamento com a palavra IDEIA, três etapas numeradas acendem e ganham um visto, e os pedaços viram uma página pronta no celular, com um novo pedido chegando.](../../assets/lessons/pt/13.webp)

## O que você aprende
Como pôr o nosso plugin grátis no chat do Claude e levar uma ideia sua até o fim, sem programar e sem instalar nada no computador.

## Por que funciona
Uma ideia grande não cabe numa resposta só. O plugin ensina o Claude a dividir a ideia em etapas, mostrar o plano antes de começar e parar no fim de cada etapa. Você decide; ele faz.

## Passo a passo
Clique num passo para abrir ou fechar.

<details open>
<summary><b>1. Ponha o plugin no Claude (uma vez só, cerca de 1 minuto)</b></summary>

1. No menu do lado esquerdo do Claude, abra **Plugins**.
2. **Add** → **Add marketplace** → **Add from a repository**, e cole:
```text
ZZtopBR/agent-harness-kit
```
3. Em **Discover**, ache `agent-harness-kit` e clique em **Add**.
4. O plugin cria arquivos. Em **Settings → Capabilities**, deixe ligada a opção **Code execution and file creation**.

O plugin é grátis, de código aberto (licença MIT) e não pede cadastro. Você usa o seu plano do Claude; segundo a ajuda do Claude, plugin vale em todos os planos.

</details>

<details>
<summary><b>2. Conte a ideia em uma frase</b></summary>

Abra uma conversa nova e diga o que você quer ver pronto, do seu jeito:
```text
Quero uma página para o meu pet shop, com pedido pelo WhatsApp.
```
Uma frase basta. O que faltar, o Claude pergunta na hora certa.

</details>

<details>
<summary><b>3. Leia o plano antes de dizer sim</b></summary>

O Claude responde com o projeto inteiro: o que ele entrega, as etapas e por onde começar. Nada foi criado ainda. Se alguma coisa não é o que você imaginou, diga agora: é a hora em que mudar não custa nada.

</details>

<details>
<summary><b>4. Diga ok e siga uma etapa de cada vez</b></summary>

Ele faz a primeira etapa, mostra o que ficou pronto, diz qual é a próxima e espera. Olhe, toque, peça ajuste. Só então diga ok para a seguinte.

</details>

<details>
<summary><b>5. Dê os dados de verdade quando ele pedir</b></summary>

Nome, serviços, preços, bairros que você atende, o número do WhatsApp. Ele não inventa: onde falta um dado, ele pergunta. Ainda não tem tudo? Diga "use um exemplo" e troque depois.

</details>

<details>
<summary><b>6. Faça o teste do cliente</b></summary>

Abra a página em outro celular e faça um pedido como se fosse um cliente. O botão abre o WhatsApp com o pedido já escrito; quem aperta enviar é o cliente. A etapa só termina quando o pedido chega no seu celular.

</details>

<details>
<summary><b>7. Feche e continue amanhã</b></summary>

Diga "fechar". O Claude entrega os arquivos: a página e a memória do projeto (o que foi feito, o que você decidiu, o que vem depois). Guarde tudo numa pasta. Para continuar outro dia, crie um **Projeto** no Claude, ponha esses arquivos nele e comece com "Boot.".

</details>

## A frase para copiar
Troque o que está entre colchetes:
```text
Quero [uma página / um site / uma loja / um aplicativo simples] para [o meu negócio], com [a coisa mais importante que ela precisa fazer].
```
Três exemplos:
- Quero uma página para o meu salão, com horário marcado pelo WhatsApp.
- Quero um cardápio para a minha marmitaria, com o pedido somado na hora.
- Quero uma página para as minhas aulas de violão, com a agenda da semana.

## Está funcionando?
A primeira resposta tem de ser um plano, e não uma página pronta. Ela termina pedindo o seu ok.

<details>
<summary><b>Se der errado</b></summary>

| O que acontece | O que fazer |
|---|---|
| O Claude já sai fazendo, sem mostrar o plano | Abra outra conversa e comece a frase com a palavra `Kickstart.` |
| O plugin não aparece em Discover | Confira o endereço colado: `ZZtopBR/agent-harness-kit`, sem espaço no fim. |
| Você pôs o plugin faz tempo | Em Plugins, clique em **Check for updates** no nosso endereço, ou ligue **Sync automatically**. |
| Ele diz que não consegue criar arquivo | Ligue **Code execution and file creation** em Settings → Capabilities. |
| O link da página não abre para outra pessoa | A página nasce fechada, só para você. Use o botão de compartilhar dela, no Claude. |

</details>

Os nomes dos menus mudam com o tempo. Se um deles não estiver onde esta lição diz, vale a [ajuda do Claude](https://support.claude.com/en/articles/13837440-use-plugins-in-claude) (em inglês). O caminho completo, também sem o menu Plugins, está em [`docs/claude-chat.md`](../../docs/claude-chat.md) (em inglês). Habilidade do kit: [`skills/harness-kickstart`](../../skills/harness-kickstart/SKILL.md) (em inglês).

---
[← 12. O mesmo erro, nunca duas vezes](12-same-mistake-never-twice.md) · [Todas as lições](README.md)

Quer isso funcionando na sua empresa? Fale com a TrustForge: https://t-forge.net/pt/contact/

Parte do [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (licença MIT). Feito na TrustForge Solutions: https://t-forge.net/pt/

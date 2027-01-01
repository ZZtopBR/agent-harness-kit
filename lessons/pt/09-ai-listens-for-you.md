[← 8. A conferência da entrega](08-ai-audits-the-delivery.md) · [Todas as lições](README.md) · [10. Decisões numeradas →](10-numbered-decisions.md) · [English](../09-ai-listens-for-you.md)

# Lição 9: A IA ouve horas de vídeo por você

**Três horas gravadas. O melhor minuto está lá dentro, e ninguém vai assistir a tudo de novo.**

![Horas de som passam por um leitor; um trecho acende, sobe da linha e sai emoldurado, com o tempo de início e a duração.](../../assets/lessons/09.webp)

## O que você aprende
Como transformar horas de vídeo gravado em texto palavra por palavra e numa lista curta dos melhores momentos.

## Por que funciona
Ninguém assiste a três horas de novo para achar um minuto. Com um texto que tem o tempo de cada palavra, a IA consegue apontar os melhores trechos de até 60 segundos.

## Passo a passo
Clique num passo para abrir ou fechar.

<details open>
<summary><b>1. Transcreva com o tempo de cada palavra</b></summary>

No seu próprio computador, para a gravação nunca sair dele: o Claude recebe só o texto. O tempo de cada palavra é o que deixa o corte ser feito depois sem ninguém sair caçando.

Gravação longa demora um pouco: uma aula de 23 minutos levou 13 num notebook comum. O Claude avisa que o trabalho continua; quando você perguntar "já terminou?", ele diz quanto já ouviu. Deixe o aplicativo aberto.

**Evite:** texto com um tempo só por parágrafo. Ele diz o que foi falado, mas não onde cortar.

</details>

<details>
<summary><b>2. Peça trechos que se entendem sozinhos</b></summary>

Uma afirmação, um motivo e um fecho, em até 60 segundos. Quem não viu o resto precisa entender.

<details>
<summary>Veja um exemplo</summary>

| Não se entende sozinho | Se entende sozinho |
|---|---|
| "...e é por isso que o outro é melhor." | "Todo mundo compra o maior. Ele quebra primeiro. Olha por quê." |

</details>

</details>

<details>
<summary><b>3. Peça começo, fim e as palavras exatas</b></summary>

Toda sugestão vem com os três. As palavras exatas deixam você julgar lendo, sem abrir o vídeo.

<details>
<summary>Veja um exemplo</summary>

```markdown
| Começo | Fim | Segundos | Primeiras palavras | Por que se entende sozinho |
|--------|-----|----------|--------------------|----------------------------|
| 00:41:07 | 00:41:52 | 45 | "O erro que todo mundo comete é..." | afirmação, exemplo, fecho |
```

</details>

</details>

<details>
<summary><b>4. Você escolhe, o corte sai pelos tempos</b></summary>

Você escolhe na tabela. O corte é feito pelos tempos de começo e fim, e não na mão, e cai sempre na ponta de uma palavra, nunca no meio.

</details>

<details>
<summary><b>5. Ouça as pontas do corte</b></summary>

Antes de publicar, ouça o primeiro e o último segundo de cada corte. Se ficou apertado ou sobrou alguma coisa, mude o tempo e corte de novo.

</details>

## Ligar em 4 passos
Precisa do aplicativo do Claude no computador (Windows ou Mac). A ferramenta é grátis e não pede cadastro.
1. Baixe [video-tools.mcpb](https://github.com/ZZtopBR/video-tools-mcp/raw/main/desktop-extension/video-tools.mcpb). É um arquivo só, com a ferramenta dentro.
2. Abra o arquivo. O Claude mostra uma janela: clique em **Install** e escolha a pasta onde ficam as suas gravações. (Se nada abrir: no aplicativo, **Settings > Extensions > Advanced settings > Install Extension...** e escolha o arquivo.)
3. Faça a primeira vez com um vídeo curto, de um minuto. Só nessa vez ela baixa o programa que ouve (o Whisper), que é grande.
4. Ponha a sua gravação na pasta e cole isto no chat, com o nome do seu vídeo no lugar de `interview.mp4`:
```markdown
Transcreva interview.mp4 com os tempos. Depois ache os trechos de até 60 segundos que se entendem sozinhos: uma afirmação, um motivo e um fecho. Me dê uma tabela com começo, fim, segundos, primeiras palavras e por que o trecho se entende sozinho, do melhor para o pior. Copie as palavras exatas. Não corte nada antes de eu escolher.
```

## Modelo para copiar
```markdown
| Começo | Fim | Segundos | Primeiras palavras | Por que se entende sozinho |
|--------|-----|----------|--------------------|----------------------------|
| 00:41:07 | 00:41:52 | 45 | "O erro que todo mundo comete é..." | afirmação, exemplo, fecho |
```

## Está funcionando?
Pegue uma linha da tabela, vá até aquele tempo no vídeo e ouça. As palavras precisam ser as da tabela, naquele segundo.

<details>
<summary><b>Se der errado</b></summary>

| O que acontece | O que fazer |
|---|---|
| O Claude diz que ainda está transcrevendo | É normal em gravação longa. Pergunte "já terminou?" daqui a alguns minutos, sem fechar o aplicativo. |
| Os nomes saem errados no texto | Dê a lista de nomes e termos antes de começar e peça para corrigir só esses. |
| Todas as sugestões parecem iguais | Peça cinco sobre assuntos diferentes, cada uma com uma abertura diferente. |
| O corte começa no meio da frase | Peça para começar na primeira palavra da frase, usando o tempo dessa palavra. |

</details>

Ferramenta: https://github.com/ZZtopBR/video-tools-mcp

---
[← 8. A conferência da entrega](08-ai-audits-the-delivery.md) · [Todas as lições](README.md) · [10. Decisões numeradas →](10-numbered-decisions.md)

Quer isso funcionando na sua empresa? Fale com a TrustForge: https://t-forge.net/pt/contact/

Parte do [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (licença MIT). Feito na TrustForge Solutions: https://t-forge.net/pt/

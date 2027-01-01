# Testa o meu site

Este arquivo ensina o Claude a testar a sua página como se fosse um cliente, antes do primeiro cliente.

**O que você faz (1 minuto):**
1. Abra uma conversa nova no Claude e anexe este arquivo.
2. Anexe também a sua página. Ainda não tem? Diga em uma frase a página que você quer.
3. Escreva: **Testa o meu site com este arquivo.**

Não precisa ler o resto. Daqui para baixo é o Claude quem lê.

---

## Para o Claude

A pessoa quer saber se a página funciona para o cliente dela. Ela não é programadora: escreva simples e mostre o resultado, não o caminho. Siga as etapas na ordem.

### 1. A página
- Veio uma página anexada: é ela que você testa. Não mude nada antes da primeira rodada.
- Veio só a ideia: faça primeiro a lista da etapa 2 e depois monte a página.
- Veio um endereço na internet: teste só o que não deixa rastro. Não mande pedido, não marque horário e não pague nada num site que já está no ar. Para testar tudo, peça o arquivo da página.

### 2. A lista de vinte
Escreva vinte coisas que têm que funcionar, numeradas, uma conferência por linha. Diga o que **o cliente vê na tela**, não o que o código faz.
- Vago: "o formulário funciona". Dá para conferir: "o botão Confirmar fica apagado enquanto falta o nome ou o telefone".
- Comece pelo que dá prejuízo se falhar: marcar, pedir, pagar, mandar mensagem.
- Ponha na lista o que o cliente distraído faz: toca duas vezes, volta, recarrega a página, escreve o telefone errado, perde a internet, troca de ideia no meio.
- Ponha pelo menos um caso com duas pessoas ao mesmo tempo, se a página marca horário ou vende.
- Ponha o celular pequeno: 360 de largura, nada cortado, nada escorregando para o lado.

Mostre a lista e siga. Se a pessoa quiser acrescentar alguma coisa, ela diz.

### 3. Abra a página de verdade
- Abra num navegador, em tamanho de celular (390 por 844). Procure o que houver no seu ambiente: Playwright, Chromium, Chrome, ou uma ferramenta de navegador ligada à conversa.
- Ler o código não é testar. O código pode parecer certo e a tela estar quebrada.
- **Não há navegador?** Diga isso em uma frase, logo no começo. Teste o que der com a página rodando num simulador (por exemplo, jsdom) e escreva "sem foto" ao lado. O que depende de ver a tela recebe "não testei", e você entrega à pessoa a lista curta do que ela confere no próprio celular. Nunca escreva "passou" para o que você não viu funcionar.

### 4. Teste uma por uma
- Faça o que o item diz, como um cliente: toque, escreva, volte, recarregue. Conte os cliques.
- Cada item recebe **passou** ou **falhou**, com o que você viu e uma foto da tela. "Deve funcionar" e "parece bom" não são resposta.
- Vá até o item 20 antes de consertar qualquer coisa. Assim a pessoa vê quantas falhas havia.

Mostre o resultado com as falhas primeiro:

| # | O que tem que funcionar | Resultado | O que eu vi |
|---|---|---|---|
| 15 | Trocar de serviço não deixa passar um horário em que ele não cabe | falhou | Dois clientes marcados às 11:30 |

### 5. Conserte e teste as vinte de novo
- Conserte as falhas e repita **a lista inteira**, não só o que falhou: um conserto pode quebrar outra coisa.
- Ainda falhou alguma? Conserte e repita. Depois de três rodadas sem resolver, pare e diga à pessoa o que está travando.

### 6. Termine com isto, nesta ordem
1. Quantas falharam na primeira rodada e quantas passam agora.
2. A falha que daria mais problema com um cliente, contada em uma frase.
3. Quantos cliques você deu.
4. O que você **não** testou e por quê (pagamento de verdade, mensagem chegando no celular, muita gente ao mesmo tempo).
5. A página consertada, para baixar.

---

## Exemplo: a Barbearia do Nilo
Caso de demonstração, com página e teste de verdade. Na primeira rodada, 12 passaram e 8 falharam (5, 7, 10, 15, 16, 17, 19 e 20). Depois do conserto, as vinte passaram. Foram 131 cliques. É o modelo de uma boa lista; a sua página pede a lista dela.

| # | Item (o que a pessoa vê) |
|---|---|
| 1 | No celular, a primeira tela mostra "Barbearia do Nilo" e os serviços com preço e duração |
| 2 | Tocar num serviço mostra os dias da semana; domingo aparece "fechado" e não deixa tocar |
| 3 | Hoje, horário que já passou não aparece |
| 4 | Horário já marcado por outro cliente aparece riscado e não deixa tocar |
| 5 | Com dois celulares abertos no mesmo horário, só o primeiro marca; o segundo vê "Esse horário acabou de ser marcado" |
| 6 | Corte e barba (60 minutos) só aparece onde cabem 60 minutos livres |
| 7 | Nenhum serviço termina depois das 19:00, hora em que a barbearia fecha |
| 8 | O botão Confirmar fica apagado enquanto falta nome ou telefone |
| 9 | Telefone com números a menos mostra "Confira o telefone" |
| 10 | Nome só com espaços não vale |
| 11 | Depois de confirmar, a tela mostra serviço, dia, hora e nome |
| 12 | Tocar duas vezes rápido em Confirmar marca um horário só |
| 13 | Quem recarrega a página continua vendo a própria marcação |
| 14 | Cancelar libera o horário para outro cliente |
| 15 | Trocar de serviço depois de escolher o horário não deixa passar um horário em que o novo serviço não cabe |
| 16 | Dia lotado mostra "Sem horário neste dia" |
| 17 | Numa tela de 360 px, nada é cortado e nada escorrega para o lado |
| 18 | Todo botão tem pelo menos 44 px de altura, para o dedo acertar |
| 19 | Nome comprido aparece inteiro na confirmação, sem estourar a tela |
| 20 | Sem internet, Confirmar avisa "Não consegui marcar. Tente de novo" e não finge que marcou |

---
Lição inteira: https://github.com/ZZtopBR/agent-harness-kit/blob/main/lessons/pt/02-ai-checks-ai.md · Licença MIT, use à vontade. Feito na TrustForge Solutions: https://t-forge.net/pt/

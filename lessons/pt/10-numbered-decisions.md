[← 9. Horas de vídeo](09-ai-listens-for-you.md) · [Todas as lições](README.md) · [11. Instruções do projeto →](11-project-instructions.md) · [English](../10-numbered-decisions.md)

# Lição 10: Decisões numeradas: a IA para de perguntar

**A IA pergunta hoje o que você já respondeu na semana passada.**

![Uma pergunta rola até um portão fechado; a placa APP-12 desce, o portão abre e a pergunta passa sem ninguém ser chamado.](../../assets/lessons/10.webp)

**[Veja o vídeo (em inglês)](https://x.com/trustforgesol/status/2130981993923948828)**

## O que você aprende
Como registrar as suas decisões para a IA aplicar em vez de perguntar de novo.

## Por que funciona
Sem as suas regras, a IA para e pergunta, ou chuta. Com 587 decisões em vigor num projeto, o dono conta que há pedidos de 30 minutos que rodam sem ele precisar entrar.

## Passo a passo
Clique num passo para abrir ou fechar.

<details open>
<summary><b>1. Guarde toda decisão num arquivo só</b></summary>

`decisions.md`. Cada decisão tem um número, a data e as suas palavras, entre aspas. As palavras importam: elas resolvem qualquer dúvida sobre o que você quis dizer.

<details>
<summary>Veja um exemplo</summary>

```markdown
### APP-12 (15/01/2026)
Dono: "Nada é enviado em meu nome sem a minha ordem."
Como aplicar: toda ferramenta que envia pede o texto da ordem.
```

</details>

</details>

<details>
<summary><b>2. Pegue o número na tabela</b></summary>

O número sai só de uma tabela de "próximo número livre", no mesmo arquivo, e a tabela anda na mesma edição. Assim, duas conversas nunca criam o mesmo número.

<details>
<summary>Veja um exemplo</summary>

```markdown
| Assunto | Próximo número livre |
|---------|----------------------|
| App     | APP-13 |
```

</details>

</details>

<details>
<summary><b>3. Cite o número, nunca copie o texto</b></summary>

Planos, processos e agenda dizem "APP-12". Quando a decisão muda, muda num lugar só.

**Evite:** colar a regra em cinco arquivos. Quatro deles vão ficar com a versão antiga.

</details>

<details>
<summary><b>4. Tire o que não vale mais</b></summary>

Decisão trocada sai do arquivo. Se a antiga fica, a IA encontra as duas e escolhe uma.

</details>

<details>
<summary><b>5. Deixe a discussão de fora</b></summary>

O que ainda está em conversa não é decisão. Vai para a agenda. Vira decisão quando você disser.

</details>

## Ligar em 2 passos
1. Salve [decisions.md](templates/project/decisions.md) como `C:\AI\my-project\decisions.md` e escreva as cinco coisas que você já cansou de responder.
2. Cole isto nas instruções do projeto:
```markdown
Minhas decisões estão em C:\AI\my-project\decisions.md. Antes de me perguntar qualquer coisa, procure lá. Se a resposta estiver lá, aplique e cite o número. Quando eu decidir algo novo, escreva lá primeiro: próximo número livre, data, minhas palavras entre aspas e como aplicar. O que ainda está em conversa não é decisão.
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
| Assunto | Próximo número livre |
|---------|----------------------|
| App     | APP-13 |

### APP-12 (15/01/2026)
Dono: "Nada é enviado em meu nome sem a minha ordem."
Como aplicar: toda ferramenta que envia pede o texto da ordem.
```
Arquivo do modelo: [`lessons/pt/templates/project/decisions.md`](templates/project/decisions.md).

## Está funcionando?
Peça algo que uma decisão já resolve. A IA precisa fazer do seu jeito e citar o número, sem perguntar.

<details>
<summary><b>Se der errado</b></summary>

| O que acontece | O que fazer |
|---|---|
| Ela continua perguntando | A decisão está escrita como história. Ponha a regra numa frase, com "Como aplicar" embaixo. |
| Duas decisões se contradizem | A nova substitui a antiga. Peça que ela procure no arquivo antes de escrever uma nova. |
| O arquivo ficou longo demais | Agrupe por assunto, com um índice no alto. A IA abre só o assunto de que precisa. |

</details>

---
[← 9. Horas de vídeo](09-ai-listens-for-you.md) · [Todas as lições](README.md) · [11. Instruções do projeto →](11-project-instructions.md)

Quer isso funcionando na sua empresa? Fale com a TrustForge: https://t-forge.net/pt/contact/

Parte do [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (licença MIT). Feito na TrustForge Solutions: https://t-forge.net/pt/

# TROUBLESHOOTING: erros com causa e conserto, por seção técnica
<!-- MARK_TS_TOP -->
> Serve a todos os projetos. Nunca se regrava inteiro: anotação nova entra no fim da seção dela.

## Comece aqui: cole esta linha nas instruções do projeto <!-- MARK_TS_PASTE -->
A IA só abre este arquivo se as instruções dela disserem onde ele está, com o caminho inteiro. Salve este arquivo e o [processes.md](processes.md) em `C:\AI\`, copie a linha e cole uma vez em cada projeto:

```text
Qualquer erro: procure primeiro em C:\AI\troubleshooting.md. Depois do conserto, escreva você mesmo a anotação: sintoma, causa, conserto, conferência, processo, prevenção. Depois ponha a prevenção como um passo desse processo, em C:\AI\processes.md. Não pergunte.
```

| Ferramenta | Onde colar a linha |
|---|---|
| Projetos do Claude (chat) | nas Instruções do projeto |
| Claude Code | no arquivo `CLAUDE.md`, na pasta principal do projeto |
| Outros agentes que programam | no arquivo `AGENTS.md`, na pasta principal do projeto |

Salvou em outra pasta? Escreva o caminho inteiro dela na linha, nos dois lugares (no Mac: `/Users/voce/AI/troubleshooting.md`). A IA precisa conseguir ler e escrever nos dois arquivos. Lição completa: https://github.com/ZZtopBR/agent-harness-kit/blob/main/lessons/pt/12-same-mistake-never-twice.md

## Como usar <!-- MARK_TS_HOW -->
1. **Antes de resolver um erro:** procure aqui pelo texto do erro e depois pela família (a ferramenta, o arquivo, o tipo de falha). Um sintoma novo pode ser uma causa antiga.
2. **Depois de resolver:** escreva a anotação no fim da seção técnica dela. Depois ponha a prevenção como um passo do processo em que o erro aconteceu (`processes.md`), com o número da anotação ao lado.
3. **As seções são técnicas, e não por projeto:** a anotação vai para a seção da tecnologia ou do processo em que o erro aconteceu, seja qual for o projeto.
4. **Código da anotação:** `TS-<n>`, uma sequência só para todos os projetos. Próximo livre: **TS-001**. Releia esta linha logo antes de usar um número e mude na mesma edição.
5. **Os erros de processo da própria IA** (afirmou sem conferir, não leu antes, não perguntou) vão para a última seção, mesmo quando aconteceram dentro de um assunto técnico.

## Vários projetos escrevendo aqui <!-- MARK_TS_SHARED_RULES -->
As mesmas regras valem para todo arquivo de todos (processos, índice, ferramentas, conquistas).
1. Nunca regravar o arquivo inteiro. Só valem duas escritas: acrescentar uma anotação no fim de uma seção ou editar um trecho de uma anotação.
2. Ler na hora de escrever: releia o trecho logo antes de gravar; outra conversa pode ter escrito nesse meio-tempo.
3. Ancorar no marcador da seção ou da anotação, nunca no número da linha: as linhas andam quando outro projeto escreve.
4. Anotação nova diz de onde veio: projeto, sessão, data.
5. Dois projetos pegaram o mesmo número? Quem perceber muda o seu, nunca o do outro.
6. Anotação de outro projeto nunca se apaga nem se reescreve. Para corrigir ou completar, ponha um adendo com data dentro dela. Anotação na seção errada muda de lugar inteira.
7. Cópia de segurança antes de editar um trecho, na pasta de cópias do projeto que está escrevendo.
8. Todo projeto aponta para cá nas suas instruções, com o caminho inteiro. Nenhum projeto tem um troubleshooting próprio.

## Índice das seções <!-- MARK_TS_INDEX -->
| Seção | Marcador |
|---|---|
| <Tecnologia ou processo> | MARK_TS_S_<AREA> |
| Erros de processo da IA | MARK_TS_S_AGENT |

---

## <Tecnologia ou processo> <!-- MARK_TS_S_<AREA> -->

### TS-000: <sintoma em uma linha> (<DD/MM/AAAA>) <!-- MARK_TS_000 -->
- **Veio de:** <projeto>, <sessão>, <data>
- **Processo:** <o processo e o passo em que aconteceu>
- **Sintoma:** <o que se viu; texto exato do erro>
- **Causa:** provada (<por quê>) | suposta (<por que ainda não está provada>)
- **Conserto:** <o que mudou, onde; o comando ou o arquivo>
- **Conferência:** <o que pegou o erro; o que prova o conserto>
- **Prevenção:** <a regra ou a conferência que impede o erro de voltar; posta no PROCESSO <n>, passo <n>>

## Erros de processo da IA <!-- MARK_TS_S_AGENT -->

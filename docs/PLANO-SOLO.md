# Plano para terminar com um time de uma pessoa

19/12/2026. O Ian assumiu o trabalho do Kauã (`spec-tester`) e do Michel (`optimizer`, testes como usuário e medição no simulador). Cada macroetapa segue o mesmo ciclo: **levantar, planejar, executar, testar, melhorar**.

## 1. Levantamento

### Regras

- Times de 1 a 6 pessoas: dá para continuar sozinho ([página do evento](https://starfieldlabs.ai)).
- O mínimo é de 3 agentes com identidade própria. O guia não exige donos diferentes ([guia](https://github.com/band-ai/starfield-buildathon-2026/blob/main/docs/participant-guide.md)).
- Treinar é livre. A rodada enviada usa sala nova, repositório novo e só o disparo como mensagem humana.

### Literatura

De cada trabalho lemos o resumo; do MAST, também as seções citadas.

| Trabalho | O que mostra | O que fazemos com isso |
|---|---|---|
| [MAST: Why Do Multi-Agent LLM Systems Fail?](https://arxiv.org/abs/2503.13657) | Verificação ausente (8,2%), errada (9,1%) e término antes da hora (6,2%) estão entre as falhas. Incluir uma verificação do objetivo geral melhorou um sistema em 15,6% | O `spec-tester` confere contra a especificação, e o `lead` só fecha com a lista de condições cumprida |
| [AgentCoder](https://arxiv.org/abs/2312.13010) | Separar quem programa, quem cria os testes e quem os executa superou os métodos comparados, com menos tokens | O `spec-tester` continua separado do `builder` |
| [Test-Driven Development for Code Generation](https://arxiv.org/abs/2402.13521) | Dar os testes junto com o enunciado aumenta os acertos | Testes escritos antes do código |
| [LLMs Cannot Self-Correct Reasoning Yet](https://arxiv.org/abs/2310.01798) | Sem retorno externo, o modelo tem dificuldade de se corrigir e pode até piorar | O veredito vem de comandos executados, nunca de releitura |
| [LLM Evaluators Recognize and Favor Their Own Generations](https://arxiv.org/abs/2404.13076) | Modelos tendem a dar nota maior ao próprio texto | Quem revisa (Haiku) usa um modelo diferente de quem programa (Sonnet) |
| [AlphaEvolve](https://arxiv.org/abs/2506.13131) | Melhorar código em ciclos, guiado por um avaliador automático, dá ganho real | O `optimizer` mede cada mudança no simulador |

**Limite:** Haiku e Sonnet são da mesma família, então a independência é parcial. Um modelo de outra empresa seria melhor, mas o grátis do OpenCode acaba em cerca de 330 chamadas. A NVIDIA só entra se passar nos mesmos testes.

## 2. Macroetapas

| # | Macroetapa | Partes pequenas | Pronto quando |
|---|---|---|---|
| A | Assumir os dois agentes | modelo e cabeçalho; script de preparo e disparo automático; testes dos mandatos no modelo final | 4 cenários aprovados no Haiku |
| B | Treino no `toy`, estágio 2 | Ian roda o script; sala nova; disparo; ler a sala e os commits; corrigir mandatos | `claimed stage: 2`, sem mensagem humana no meio |
| C | Exposure, estágio 1 | sala e repositório novos; disparo; medir a cota gasta; medir a perda no simulador | `claimed stage: 1` e perda menor que a da política inicial |
| D | Exposure, estágios 2 a 4 | uma sala por estágio; conferir a cota entre elas; olhar a tela no celular e no computador | cada estágio reconhecido no modo isolado |
| E | Entrega | `room-N.json` revisado; `usage.json`; `README.md`; `FACTORY.md`; gitleaks; apresentação; vídeo | `harness check` sem erro e envio até 21/12, 12:00 |

A macroetapa C já roda nas condições da rodada oficial. Se ficar boa, ela **é** a entrega; se não, vira treino e começamos outra do zero. Isso economiza cota.

## 3. O que pode dar errado

| Risco | Sinal | Resposta |
|---|---|---|
| Cota do Claude (os 4 agentes dividem a mesma) | Limite de 5 h acima de 60% no fim de um estágio | Esperar renovar antes da próxima sala: a pausa entre salas não conta no tempo |
| Memória do PC (16 GB) | Teste oficial falha por tempo | Fechar programas; um teste por vez, garantido pelo script |
| Haiku deixa passar defeito | Defeito achado depois de um PASS | Subir o `spec-tester` para o Sonnet |
| Falta de tempo | Estágio 2 não fechado até 20/12 à noite | Entregar os estágios prontos: a pontuação exige a sequência, não os quatro |

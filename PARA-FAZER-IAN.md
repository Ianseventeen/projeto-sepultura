# PARA FAZER — Ian

```
+==========================================================+
|   >>>  TRABALHO EM PARALELO  <<<                         |
|   [ ]-->[ ]-->[ ]    o que voce pode ir adiantando       |
+==========================================================+
```

Última atualização: 19/12/2026. O prazo é 21/12, 14:00 de Brasília (envio planejado até 12:00). Plano completo: [PLANO-SOLO.md](docs/PLANO-SOLO.md).

## Agora: bloqueia tudo

- [ ] **Rodar o script de preparo** (5 min). *Por quê:* ele cria o `spec-tester` e o `optimizer` na sua conta. O BAND novo (0.6.3) só aceita isso de uma pessoa, então o Claude não consegue fazer por você. *Como:* abrir o PowerShell pelo menu Iniciar e rodar o comando de [COMO-RODAR.md](docs/COMO-RODAR.md#preparar-uma-rodada).
- [ ] **Criar a sala e disparar o treino** (5 min). *Como:* no BAND, sala nova com os 4 agentes `@ianmoraiscosta/...`, colar (o script já copiou o texto), enviar uma vez e não escrever mais nada até o relatório final do `lead`.

## Durante as rodadas

- [ ] **PC na tomada, sem suspender, Docker aberto, programas pesados fechados.** *Por quê:* são 16 GB de memória para os 4 agentes e os testes.
- [ ] **Não usar o Claude em outras conversas.** *Por quê:* os 4 agentes dividem o mesmo limite de 5 h e o semanal.
- [ ] **Internet:** reiniciar o roteador antes e deixar o 4G do celular pronto. *Por quê:* em 18/12, às 23h, a conexão falhou e os agentes pararam.

## Até 20/12

- [ ] **Atualizar o time na página do Starfield Labs** (5 min). *Por quê:* o Kauã e o Michel saíram. Conferir se a inscrição continua válida só com você.
- [ ] **Decidir se tira o acesso de escrita do Kauã e do Michel** nos dois repositórios do GitHub (2 min). *Recomendação:* tirar, porque um commit por engano durante a rodada bagunçaria o histórico. O repositório da entrega será criado só com você.
- [ ] **Criar a conta da NVIDIA** (10 min), só como reserva. *Como:* [passo a passo](docs/MODELOS-E-COTAS.md#criar-a-reserva-da-nvidia-10-min). Antes de trocar, avise: o modelo novo precisa passar nos testes.

## Não bloqueia

- [ ] Ver o vídeo de boas-vindas: https://www.youtube.com/watch?v=9x3uJoTuqT4

## Perguntas para a organização (Discord do Starfield ou do BAND)

- [ ] O repositório da entrega precisa ser outro repo no GitHub, ou pode ser este com o histórico zerado?
- [ ] Um script de benchmark nosso fora de `stage-N/` conta como "código escrito à mão"?
- [ ] Existe lista de modelos proibidos no evento? (O harness tem essa verificação, mas a lista não está no repositório.)

## Feito

- [x] Time: só o Ian desde 19/12. O evento aceita de 1 a 6 pessoas.
- [x] Ubuntu 24.04 no WSL2, Docker e harness funcionando.
- [x] BAND Desktop, OpenCode e OpenRouter funcionando. Crédito no OpenRouter cancelado: a decisão é não gastar dinheiro.
- [x] Modelos (19/12): `builder` no Claude Sonnet; `lead`, `spec-tester` e `optimizer` no Claude Haiku.
- [x] Claude Code logado com o plano Pro, e o builder rodando nele com o Sonnet 5.5.
- [x] Usage credits desligados (conferido em 18/12).
- [x] 4 mandatos reescritos e testados com 10 cenários, todos aprovados ([resultados](avaliacao/README.md)).
- [x] `spec-tester` e `optimizer` assumidos e testados no Claude Haiku; cinco falhas achadas e corrigidas nos mandatos (19/12).
- [x] Pasta do builder isolada das suas configurações pessoais (testado em 18/12).
- [x] Treino do `toy` estágio 1 com lead e builder: aprovado no teste oficial em 18/12.
- [x] PR do Kauã (spec-tester, optimizer e Codex) revisado e mesclado.
- [x] Repositório privado do treino criado, só seu: https://github.com/Ianseventeen/dark-factory-treino
- [x] Repositório público do grupo criado: https://github.com/Ianseventeen/projeto-sepultura-treino
- [x] Brecha fechada: o `lead` lia o seu `CLAUDE.md` pessoal pelo OpenCode (18/12).

---

```
+==========================================================+
|        ___                                               |
|   __  /   \  __      QUESTOES LEGAIS                     |
|  |  |/_____\|  |     o essencial para este projeto       |
|  |__|       |__|                                        |
+==========================================================+
```

Não é aconselhamento jurídico.

- **Licença MIT.** O evento exige entrega "MIT-compliant", e o LICENSE já está no repositório. Toda biblioteca usada precisa ter licença compatível. Fonte: página do evento, seção Prizes.
- **Propriedade do projeto.** Você continua dono do que é seu. O Kauã escreveu parte dos mandatos e o piloto em `infra/band`; o crédito dele está no README. O Starfield recebe uma licença para exibir o projeto e os jurados podem avaliá-lo. Fonte: https://starfieldlabs.ai/terms, seção 7.
- **Dados pessoais no repositório público.** O `room.json` sai do BAND **sem nenhuma censura**. Revisar antes de publicar (chaves, e-mails, caminhos com nome de usuário). Nos commits dos dois repositórios, o e-mail é o noreply do GitHub. Em 18/12, uma busca por padrões de chaves e senhas no histórico do projeto não achou nada; falta rodar o gitleaks.
- **Termos dos provedores de IA.** Os 4 agentes usam a sua conta. A Anthropic permite usar a assinatura no Claude Code original: https://code.claude.com/docs/en/legal-and-compliance.
- **Prêmio e impostos.** Os vencedores podem ter que comprovar identidade e cuidam dos próprios impostos. O pagamento pode levar até 90 dias. Se houver prêmio, consulte um contador sobre a declaração de rendimento recebido do exterior. Fonte: https://starfieldlabs.ai/terms, seção 5.

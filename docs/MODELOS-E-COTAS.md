# Modelos e cotas

Atualizado em 19/12/2026.

## Quem usa o quê

| Agente | Principal | Reserva |
|---|---|---|
| `lead` | Claude Haiku 5.5, esforço médio | NVIDIA grátis, pelo OpenCode |
| `builder` | Claude Sonnet 5.5, esforço médio | NVIDIA grátis, pelo OpenCode |
| `spec-tester` | Claude Haiku 5.5, esforço médio | Claude Sonnet 5.5 |
| `optimizer` | Claude Haiku 5.5, esforço alto | Claude Sonnet 5.5 |

Tudo roda no PC do Ian, com o Claude Pro dele. **Os 4 agentes e qualquer conversa no Claude dividem a mesma cota** (limite de 5 h e limite semanal). Os usage credits estão desligados: ao bater o limite, para em vez de cobrar.

Só o `builder` usa o Sonnet, porque ele escreve o produto. Os outros usam o Haiku para poupar cota e para que quem revisa não seja o mesmo modelo que programou.

A cota grátis do OpenCode acaba com cerca de 330 chamadas. Ela serve só para testes. Antes de passar qualquer agente para a NVIDIA, rodar os testes dele com o modelo novo ([avaliação](../avaliacao/README.md)).

## Fila de modelos

O BAND não troca de modelo sozinho. A troca é feita por nós, **entre um estágio e outro**, nunca no meio:

1. O estágio termina, com o relatório final do `lead`.
2. Conferir a cota do Claude. Se restar menos de 40% do limite de 5 h, esperar renovar.
3. Se for trocar um modelo, mudar o cabeçalho do mandato e rodar o [script de preparo](COMO-RODAR.md): ele aplica no BAND o que está no cabeçalho, e os jurados comparam os dois.
4. Abrir a sala nova do estágio seguinte e disparar.

A pausa entre salas não conta no tempo de entrega. Se um modelo trocar entre estágios, o `FACTORY.md` diz qual rodou em cada um.

## Criar a reserva da NVIDIA (10 min)

1. Criar a conta em https://build.nvidia.com e gerar uma chave de API.
2. No PowerShell: `opencode.cmd auth login`, escolher **NVIDIA** e colar a chave ali. A chave nunca vai para o chat nem para o GitHub.
3. Conferir com `opencode.cmd models nvidia`.

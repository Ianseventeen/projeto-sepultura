# Modelo do disparo oficial

O disparo é a **única** mensagem humana da rodada. Mandamos um por estágio, cada um numa sala nova, só depois do relatório final do estágio anterior.

## Pode e não pode

| Pode | Não pode |
|---|---|
| O que construir, onde e com qual especificação | Escolher algoritmo, banco ou desenho |
| Como os agentes devem trabalhar | Contar o que falhou em treinos |
| Como rodar a verificação oficial | Citar ou adiantar algo de um estágio futuro |
| Quem está na sala | Escrever de novo porque algo travou |

Um disparo repetido conta como nova tentativa, e um "pode continuar" conta como condução.

## Texto

O modelo está em [scripts/disparo.txt](../scripts/disparo.txt). O [script de preparo](COMO-RODAR.md) troca o estágio, a trilha e o repositório, e deixa o texto copiado. Ninguém edita à mão.

## Antes de enviar

- [ ] Script de preparo rodado com o nome novo da rodada, a trilha e o estágio ([como](COMO-RODAR.md)).
- [ ] Sala nova, só com os 4 agentes do Ian.
- [ ] Repositório novo, com `mandates/` na versão final, commitado antes do disparo.
- [ ] Os 4 agentes reiniciados, sem memória, e com o modelo igual ao do cabeçalho do mandato.
- [ ] Docker aberto e PC na tomada, sem suspender.
- [ ] Cota do Claude e dos outros modelos com folga.
- [ ] O texto cabe em 5.000 caracteres. Enviar em **uma** mensagem.

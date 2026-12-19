# Como rodar a fábrica

Atualizado em 19/12/2026. O Kauã e o Michel saíram do time em 19/12. Os 4 agentes agora são do Ian e rodam no PC dele. O evento aceita times de 1 a 6 pessoas ([página do evento](https://starfieldlabs.ai)).

## Os agentes

| Agente | Handle no BAND | Modelo |
|---|---|---|
| `lead` | `@ianmoraiscosta/lead` | Claude Haiku 5.5 |
| `builder` | `@ianmoraiscosta/builder` | Claude Sonnet 5.5 |
| `spec-tester` | `@ianmoraiscosta/spec-tester` | Claude Haiku 5.5 |
| `optimizer` | `@ianmoraiscosta/optimizer` | Claude Haiku 5.5 |

Cada agente tem o seu próprio clone em `band-work\<rodada>\<agente>`. Assim ninguém disputa a mesma pasta, e o código passa de um para o outro por `git push` e `git pull`.

## Preparar uma rodada

O BAND 0.6.3 só aceita criar ou mudar agentes quando **uma pessoa** faz isso. Por isso quem roda o script é o Ian, num PowerShell aberto pelo menu Iniciar:

```powershell
powershell -ExecutionPolicy Bypass -File "$HOME\Downloads\Ian\Hackathons\DarkFactory\scripts\preparar-rodada.ps1" -Nome treino-4 -Trilha toy -Estagio 2
```

O script ([preparar-rodada.ps1](../scripts/preparar-rodada.ps1)) pode ser repetido sem problema. Para cada agente, ele:

1. cria ou atualiza o clone;
2. desliga as configurações pessoais do Ian ([claude-isolado.json](../scripts/claude-isolado.json)), porque a regra trata esse texto como parte do mandato;
3. copia para `job/` **só** o material até o estágio atual: assim nenhum agente consegue ler um estágio futuro;
4. cria o agente no BAND, se faltar, e aplica o modelo e o esforço do cabeçalho do mandato;
5. carrega o mandato e monta o disparo do estágio ([modelo](../scripts/disparo.txt)), já copiado para colar.

Depois: criar uma **sala nova** com os 4 agentes, colar o disparo e enviar uma vez só.

## Repositórios

| Repositório | Para quê | Quem escreve |
|---|---|---|
| [projeto-sepultura](https://github.com/Ianseventeen/projeto-sepultura) | Mandatos, scripts e documentos | Ian |
| [projeto-sepultura-treino](https://github.com/Ianseventeen/projeto-sepultura-treino) | Código dos treinos | Agentes |
| Repositório da entrega (ainda não criado) | Rodada oficial, um por tentativa: começa vazio | Agentes |

## Regras da sala

- **Depois do disparo, ninguém escreve** até o relatório final do `lead`, nem nos treinos.
- **Menções** só funcionam com o handle completo da tabela.
- **Um teste pesado por vez.** O [official-check.sh](../scripts/official-check.sh) já faz fila sozinho.
- **PC ligado na tomada, sem suspender**, com o Docker aberto e o mínimo de programas: são 16 GB de memória para os 4 agentes, o Docker e os testes.

## Relatório de uso

Os 4 agentes rodam no Claude Code do mesmo PC, então `harness usage` enxerga todos. Cada clone fica em `band-work\<rodada>`, e é essa pasta que o comando recebe.

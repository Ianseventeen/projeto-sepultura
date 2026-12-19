# Prepara os 4 agentes no PC do Ian para um treino ou para a rodada oficial.
# Rode VOCÊ, num PowerShell aberto pelo menu Iniciar: o BAND só aceita mudança feita por uma pessoa.
#   -Nome     pasta da rodada em band-work (use um nome novo a cada rodada)
#   -Repo     repositório de resultado que os agentes vão clonar
#   -Trilha, -Estagio  copia SO o material desse estagio (e dos anteriores) para job/ em cada clone
# No fim, o disparo do estágio (modelo em disparo.txt) vai para a área de transferência.
#   -SoPastas prepara só as pastas, sem falar com o BAND
param(
  [string]$Nome = 'treino-4',
  [string]$Repo = 'https://github.com/Ianseventeen/projeto-sepultura-treino',
  [ValidateSet('toy', 'exposure')][string]$Trilha = 'toy',
  [ValidateRange(1, 4)][int]$Estagio = 1,
  [switch]$SoPastas
)
$proj = Split-Path $PSScriptRoot -Parent
$base = Join-Path $HOME "band-work\$Nome"
$band = Join-Path $env:LOCALAPPDATA 'Programs\jam\bin\band.exe'
$dono = 'ianmoraiscosta'
$seats = 'lead', 'builder', 'spec-tester', 'optimizer'
$desc = @{
  'lead'        = 'Plans the job, hands off work and closes each stage'
  'builder'     = 'Builds the product: service, storage, interface and packaging'
  'spec-tester' = 'Writes black-box tests from the specification and verifies every revision'
  'optimizer'   = 'Improves the parts judged by a number and reviews the code'
}
$falhas = @()

New-Item -ItemType Directory -Force $base | Out-Null
$origem = "\\wsl.localhost\Ubuntu-24.04\home\cliente\band\starfield-buildathon-2026\challenges\$Trilha"
if (-not (Test-Path $origem)) { wsl.exe -d Ubuntu-24.04 -- true }
if (-not (Test-Path $origem)) { Write-Host "Nao achei $origem. O Ubuntu esta ligado?" -ForegroundColor Red; exit 1 }
$isola = Join-Path $PSScriptRoot 'claude-isolado.json'

foreach ($s in $seats) {
  Write-Host "`n== $s" -ForegroundColor Cyan
  $mandato = Join-Path $proj "mandates\$s.md"
  $cab = @{}
  Get-Content $mandato -TotalCount 8 | ForEach-Object { if ($_ -match '^(Harness|Model|Effort): (.+)$') { $cab[$Matches[1]] = $Matches[2].Trim() } }
  if ($cab.Harness -ne 'Claude Code') { Write-Host "  o mandato pede $($cab.Harness); este script so configura Claude Code" -ForegroundColor Red; $falhas += $s; continue }

  # Um clone por agente: ninguem disputa a mesma pasta.
  $pasta = Join-Path $base $s
  if (-not (Test-Path (Join-Path $pasta '.git'))) {
    git clone --quiet $Repo $pasta
    if ($LASTEXITCODE) { Write-Host '  o clone falhou' -ForegroundColor Red; $falhas += $s; continue }
  } else { git -C $pasta pull --quiet --no-rebase --no-edit }
  git -C $pasta config user.name $s
  git -C $pasta config user.email "$s@factory.local"
  git -C $pasta config core.autocrlf false
  New-Item -ItemType Directory -Force (Join-Path $pasta '.claude') | Out-Null
  Copy-Item $isola (Join-Path $pasta '.claude\settings.local.json') -Force
  $exc = Join-Path $pasta '.git\info\exclude'
  if (-not (Select-String -Path $exc -SimpleMatch '.claude/settings.local.json' -Quiet)) { Add-Content $exc '.claude/settings.local.json' -Encoding ascii }

  # Material do estagio, fora do git. Nada de estagios futuros chega ao agente.
  $job = Join-Path $pasta 'job'
  New-Item -ItemType Directory -Force "$job\spec", "$job\test" | Out-Null
  if (-not (Select-String -Path $exc -SimpleMatch '/job/' -Quiet)) { Add-Content $exc '/job/' -Encoding ascii }
  Copy-Item "$PSScriptRoot\official-check.sh" "$job\official-check.sh" -Force
  Copy-Item "$PSScriptRoot\job-python.sh" "$job\python.sh" -Force
  Copy-Item "$origem\test\*.py" "$job\test" -Exclude 'world_*.py' -Force
  foreach ($n in 1..$Estagio) {
    Copy-Item "$origem\spec\stage-$n.md" "$job\spec" -Force
    New-Item -ItemType Directory -Force "$job\test\stage_$n" | Out-Null
    Copy-Item "$origem\test\stage_$n\*.py" "$job\test\stage_$n" -Force
    if (Test-Path "$origem\test\world_$n.py") { Copy-Item "$origem\test\world_$n.py" "$job\test" -Force }
  }
  Write-Host "  pasta: $pasta (material ate o estagio $Estagio)"
  if ($SoPastas) { continue }

  # Cria o agente se ele nao existir, depois aplica sempre a mesma configuracao do cabecalho do mandato.
  & $band --as "$dono/$s" runtime template show | Out-Null
  if ($LASTEXITCODE) {
    Write-Host '  criando o agente no BAND...'
    & $band agent create --name $s --handle $s --description $desc[$s] --cwd $pasta --transport claude-code-cli --spawn-command claude --runtime-model $cab.Model --runtime-effort $cab.Effort --claude-permission-mode auto --claude-context-mode local_config --claude-strict-mcp-config --instructions-file $mandato
    if ($LASTEXITCODE) { $falhas += $s; continue }
  }
  & $band --as "$dono/$s" runtime template set --transport claude-code-cli --spawn-command claude --spawn-cwd $pasta --runtime-model $cab.Model --runtime-effort $cab.Effort --claude-permission-mode auto --claude-context-mode local_config --claude-strict-mcp-config --git-author-name $s --git-author-email "$s@factory.local" | Out-Null
  if ($LASTEXITCODE) { $falhas += $s; continue }
  & $band --as "$dono/$s" agent instructions set --instructions-file $mandato | Out-Null
  if ($LASTEXITCODE) { $falhas += $s; continue }
  Write-Host "  BAND: $($cab.Model), esforco $($cab.Effort), mandato carregado" -ForegroundColor Green
}

Write-Host ''
if ($falhas) { Write-Host "FALTOU: $(($falhas | Select-Object -Unique) -join ', '). Copie a mensagem de erro acima e mande ao Claude." -ForegroundColor Red; exit 1 }
Write-Host 'Tudo pronto.' -ForegroundColor Green

$linhas = Get-Content (Join-Path $PSScriptRoot 'disparo.txt') -Encoding UTF8 | ForEach-Object {
  if ($_ -match '^\[(.+?)\](.*)$') {
    $vale = switch ($Matches[1]) { '2+' { $Estagio -ge 2 } '3-' { $Estagio -le 3 } 'exposure' { $Trilha -eq 'exposure' } }
    if ($vale) { $Matches[2] }
  } else { $_ }
}
$texto = ($linhas -join "`n").Replace('{N}', "$Estagio").Replace('{P}', "$($Estagio - 1)").Replace('{T}', $Trilha).Replace('{REPO}', $Repo)
$arq = Join-Path $base "disparo-$Trilha-$Estagio.txt"
[IO.File]::WriteAllText($arq, $texto)
Set-Clipboard $texto
Write-Host "Disparo copiado (e salvo em $arq)."
Write-Host 'No BAND: crie uma sala NOVA so com os 4 agentes, cole com Ctrl+V e envie uma vez.'

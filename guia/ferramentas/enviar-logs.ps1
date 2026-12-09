# enviar-logs.ps1 - junta os logs do LarpCity / LarpCity Neo em um ZIP pronto para anexar a um pedido de ajuda.
#
# O que faz:
#   1. Acha a sua pasta Larp ou LarpNeo (a que tem bin\larp.exe).
#   2. Copia SO os arquivos de diagnostico (veja a lista abaixo) para uma pasta temporaria.
#   3. Troca o seu nome de usuario do Windows e o nome do PC por "USUARIO" e "PC" nas copias.
#   4. Cria um ZIP na Area de Trabalho.
#
# O que NAO faz: nao altera nenhum arquivo original, nao envia nada pela internet,
# nao inclui saves, cache, nem o jogo.
#
# Arquivos incluidos (se existirem): logs\play.log, logs\crash-*.txt, BUILD.txt, options.ini,
# recommended-settings.txt e data\7952987A\settings.ini.
# Alternativa na versao regular: "bin\larp.exe zip-logs" cria o proprio ZIP em logs\larp-logs-*.zip
# (abra e revise antes de anexar; ele nao troca o seu nome de usuario).
param(
    [string]$Pasta,
    [string]$Saida = [Environment]::GetFolderPath('Desktop')
)
$ErrorActionPreference = 'Stop'

function Test-PastaLarp([string]$p) {
    $p -and (Test-Path -LiteralPath (Join-Path $p 'bin\larp.exe'))
}

# --- achar a pasta ---
$cand = @()
if ($Pasta) { $cand += $Pasta }
$cand += $PSScriptRoot
$cand += (Split-Path -Parent $PSScriptRoot)
$cand += (Get-Location).Path
$achada = $cand | Where-Object { Test-PastaLarp $_ } | Select-Object -First 1
while (-not $achada) {
    Write-Host ''
    Write-Host 'Nao achei a pasta do jogo (a que tem bin\larp.exe dentro).' -ForegroundColor Yellow
    $r = Read-Host 'Cole aqui o caminho da pasta Larp ou LarpNeo (ou deixe vazio para sair)'
    if (-not $r) { exit 1 }
    $r = $r.Trim().Trim('"')
    if (Test-PastaLarp $r) { $achada = $r } else { Write-Host "Nao existe bin\larp.exe em: $r" -ForegroundColor Red }
}
$achada = (Resolve-Path -LiteralPath $achada).Path.TrimEnd('\')
$tipo = if (Test-Path -LiteralPath (Join-Path $achada 'README-NEO.txt')) { 'LarpNeo' } else { 'Larp' }
Write-Host ''
Write-Host "Pasta encontrada: $achada  ($tipo)"

# --- lista de arquivos ---
$arqs = New-Object System.Collections.Generic.List[string]
$logs = Join-Path $achada 'logs'
foreach ($n in 'play.log') { $f = Join-Path $logs $n; if (Test-Path -LiteralPath $f) { $arqs.Add($f) } }
if (Test-Path -LiteralPath $logs) { Get-ChildItem -LiteralPath $logs -Filter 'crash-*.txt' -File | ForEach-Object { $arqs.Add($_.FullName) } }
foreach ($rel in 'BUILD.txt', 'options.ini', 'recommended-settings.txt', 'data\7952987A\settings.ini') {
    $f = Join-Path $achada $rel; if (Test-Path -LiteralPath $f) { $arqs.Add($f) }
}
if ($arqs.Count -eq 0 -or -not ($arqs | Where-Object { $_ -like '*play.log' })) {
    Write-Host 'Nao encontrei logs\play.log. Abra o jogo ao menos uma vez e tente de novo.' -ForegroundColor Red
    exit 1
}

# --- trocar dados pessoais ---
$usuario = $env:USERNAME; $pc = $env:COMPUTERNAME
$tmp = Join-Path ([IO.Path]::GetTempPath()) ("larp-logs-" + [Guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Path $tmp | Out-Null
$trocas = 0
$utf8 = New-Object Text.UTF8Encoding($false)
foreach ($f in $arqs) {
    $rel = $f.Substring($achada.Length).TrimStart('\')
    $dest = Join-Path $tmp ($rel -replace '\\', '__')
    $txt = [IO.File]::ReadAllText($f)
    $antes = $txt
    # caminhos do tipo C:\Users\<usuario>\...
    if ($usuario) { $txt = [regex]::Replace($txt, '(?i)([A-Za-z]:\\Users\\)' + [regex]::Escape($usuario) + '(?=[\\/"'' ,;:)\]]|$)', '${1}USUARIO') }
    # nome solto (so se for longo o bastante para nao estragar o texto)
    if ($usuario -and $usuario.Length -ge 4) { $txt = [regex]::Replace($txt, '(?i)\b' + [regex]::Escape($usuario) + '\b', 'USUARIO') }
    if ($pc -and $pc.Length -ge 4) { $txt = [regex]::Replace($txt, '(?i)\b' + [regex]::Escape($pc) + '\b', 'PC') }
    if ($txt -ne $antes) { $trocas++ }
    [IO.File]::WriteAllText($dest, $txt, $utf8)
}

# --- criar o ZIP ---
if (-not (Test-Path -LiteralPath $Saida)) { New-Item -ItemType Directory -Path $Saida | Out-Null }
$zip = Join-Path $Saida ("larp-logs-{0}-{1}.zip" -f $tipo, (Get-Date -Format 'yyyyMMdd-HHmm'))
Compress-Archive -Path (Join-Path $tmp '*') -DestinationPath $zip -Force
Remove-Item -LiteralPath $tmp -Recurse -Force

Write-Host ''
Write-Host 'PRONTO!' -ForegroundColor Green
Write-Host "ZIP criado em: $zip"
Write-Host ''
Write-Host 'Arquivos incluidos:'
$arqs | ForEach-Object { '  - ' + $_.Substring($achada.Length).TrimStart('\') }
Write-Host ''
Write-Host "Arquivos em que o seu nome de usuario ou do PC foram trocados: $trocas"
Write-Host ''
Write-Host 'ANTES DE ENVIAR:' -ForegroundColor Yellow
Write-Host '  1. Abra o ZIP e olhe o play.log no Bloco de Notas. Procure por seu nome, e-mail ou outros dados pessoais.'
Write-Host '  2. Apague o que nao quiser divulgar. Logs e pedidos de ajuda no GitHub sao PUBLICOS.'
Write-Host '  3. Nao envie saves, senhas, chaves ou documentos.'
try { Start-Process explorer.exe "/select,`"$zip`"" } catch {}

# 실습에 쓰는 스킬을 한 번에 넣는다 (Windows).
# 이미 있는 폴더는 건드리지 않는다. 이 스크립트가 넣은 것만 목록 파일에 적어 두고, uninstall.ps1 이 그것만 지운다.
# powershell -ExecutionPolicy Bypass -File install.ps1           없는 것만 넣는다
# powershell -ExecutionPolicy Bypass -File install.ps1 -Update   이 스크립트가 넣었던 것을 최신으로 다시 받는다
param([switch]$Update)

$skills = Join-Path $env:USERPROFILE '.claude\skills'
$agents = Join-Path $env:USERPROFILE '.claude\agents'
$list = Join-Path $skills '.office-skills-installed'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$tmp = Join-Path $env:TEMP ('office-skills-' + [guid]::NewGuid().ToString('N'))

New-Item -ItemType Directory -Force $skills, $agents, $tmp | Out-Null
if (-not (Test-Path $list)) { New-Item -ItemType File $list | Out-Null }

function Put($src, $dst, $name) {
    if (-not (Test-Path $src)) {
        Write-Output "실패       $name (원본에서 찾지 못함)"
    } elseif (-not (Test-Path $dst)) {
        Copy-Item -Recurse -Force $src $dst
        Add-Content -Path $list -Value $dst -Encoding UTF8
        Write-Output "설치함     $name"
    } elseif ($Update -and (@(Get-Content $list -Encoding UTF8) -contains $dst)) {
        Remove-Item -Recurse -Force $dst
        Copy-Item -Recurse -Force $src $dst
        Write-Output "새로 받음  $name"
    } else {
        Write-Output "이미 있음  $name (설치하지 않음)"
    }
}

function Fetch($url, $dir) {
    git clone --quiet --depth 1 $url $dir 2>$null
    if ($LASTEXITCODE -ne 0) { Write-Output "실패       $url (내려받지 못함)" }
}

# 1. 이 repo 의 스킬
Get-ChildItem -Directory (Join-Path $here 'skills') | ForEach-Object {
    Put $_.FullName (Join-Path $skills $_.Name) $_.Name
}

# 2. grill-me (grilling 을 부르므로 둘 다)
Fetch 'https://github.com/mattpocock/skills' "$tmp\mp"
if (Test-Path "$tmp\mp") {
    Put "$tmp\mp\skills\productivity\grill-me" (Join-Path $skills 'grill-me') 'grill-me'
    Put "$tmp\mp\skills\productivity\grilling" (Join-Path $skills 'grilling') 'grilling'
}

# 3. taste-skill (스킬 이름이 design-taste-frontend)
Fetch 'https://github.com/Leonxlnx/taste-skill' "$tmp\taste"
if (Test-Path "$tmp\taste") {
    Put "$tmp\taste\skills\taste-skill" (Join-Path $skills 'design-taste-frontend') 'design-taste-frontend (taste-skill)'
}

# 4. im-not-ai (스킬과 에이전트 파일)
Fetch 'https://github.com/epoko77-ai/im-not-ai' "$tmp\imnotai"
if (Test-Path "$tmp\imnotai") {
    Get-ChildItem -Directory "$tmp\imnotai\skills" | ForEach-Object {
        Put $_.FullName (Join-Path $skills $_.Name) "$($_.Name) (im-not-ai)"
    }
    Get-ChildItem -File "$tmp\imnotai\agents" -Filter '*.md' | ForEach-Object {
        Put $_.FullName (Join-Path $agents $_.Name) "agents/$($_.Name) (im-not-ai)"
    }
}

Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
Write-Output '끝. 새로 넣은 스킬은 새 대화를 열어야 보인다.'

# install.ps1 이 넣은 것만 지운다 (Windows). 그 전부터 있던 스킬은 목록에 없어서 남는다.
# powershell -ExecutionPolicy Bypass -File uninstall.ps1

$claude = Join-Path $env:USERPROFILE '.claude'
$skills = Join-Path $claude 'skills'
$agents = Join-Path $claude 'agents'
$list = Join-Path $skills '.office-skills-installed'

if (-not (Test-Path $list)) {
    Write-Output "지울 것이 없다 (설치 목록 $list 이 없음)"
    exit 0
}

Get-Content $list -Encoding UTF8 | Where-Object { $_ } | ForEach-Object {
    $p = $_
    $short = $p.Replace("$claude\", '')
    if (-not ($p.StartsWith("$skills\") -or $p.StartsWith("$agents\"))) {
        Write-Output "건너뜀     $p (스킬, 에이전트 폴더 밖)"
    } elseif (Test-Path $p) {
        Remove-Item -Recurse -Force $p
        Write-Output "지움       $short"
    } else {
        Write-Output "이미 없음  $short"
    }
}

Remove-Item -Force $list
Write-Output '끝. ego lite, Aside, Claude 크롬 확장은 앱과 크롬에서 직접 지운다.'

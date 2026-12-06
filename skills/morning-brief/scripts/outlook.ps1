# PC 에 설치된 Outlook 앱(클래식)의 메일과 일정을 읽는다. 커넥터와 관리자 승인이 필요 없다.
# Outlook 이 한 번 열려 계정이 들어가 있어야 한다. 결과는 JSON(UTF-8)으로 나온다.
#
#   powershell -NoProfile -ExecutionPolicy Bypass -File outlook.ps1 status
#   ... outlook.ps1 sync                              Outlook 창을 열고 새 메일을 받아 온다 (30초쯤)
#   ... outlook.ps1 inbox -Days 3 [-Body]             받은편지함 (-Body 는 본문까지)
#   ... outlook.ps1 sent -Days 7 [-Body]              보낸편지함
#   ... outlook.ps1 calendar -Days 14                 오늘부터 14일 일정
#   ... outlook.ps1 attachments -Id <id> -Out <폴더>   그 메일의 첨부를 폴더에 저장
#   ... outlook.ps1 draft -Id <id> -BodyFile <txt>    그 메일의 답장을 임시 보관함에 저장 (보내지 않는다)
#   ... outlook.ps1 event -Subject .. -Start "2026-12-18 18:30" -Minutes 120 [-Location ..] [-BodyFile ..]
#
# 화면에 한글이 깨져 나오면 -OutFile <경로.json> 을 붙여 파일로 받아 읽는다.
# 계정이 여럿이면 -Account <status 에 나온 번호나 메일 주소> 를 붙인다. 없으면 Outlook 의 기본 계정이다.
param(
  [Parameter(Position = 0)][string]$Command = 'status',
  [int]$Days = 3,
  [switch]$Body,
  [string]$Account,
  [string]$Id,
  [string]$Out,
  [string]$BodyFile,
  [string]$Subject,
  [string]$Start,
  [int]$Minutes = 60,
  [string]$Location,
  [string]$OutFile
)
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

function Emit($o) {
  $json = ConvertTo-Json -InputObject $o -Depth 5
  if ($OutFile) { [IO.File]::WriteAllText($OutFile, $json, (New-Object Text.UTF8Encoding $false)); "saved $OutFile" }
  else { $json }
}
function Fail($msg) { Emit @{ error = $msg }; exit 1 }

try { $ol = New-Object -ComObject Outlook.Application }
catch { Fail 'Outlook 앱(클래식)을 열 수 없다. 설치돼 있는지, 새 Outlook 이 아닌지 확인한다.' }
$ns = $ol.GetNamespace('MAPI')

function Get-Store {
  if (-not $Account) { return $ns.DefaultStore }
  $i = 0
  foreach ($a in $ns.Accounts) {
    $i++
    if ("$i" -eq $Account -or $a.SmtpAddress -eq $Account -or $a.DisplayName -eq $Account) { return $a.DeliveryStore }
  }
  Fail "계정 $Account 을 Outlook 에서 찾지 못했다. status 로 계정 목록을 본다."
}
function Get-Connected { return ($ns.ExchangeConnectionMode -ge 500) }
function Get-Latest {
  $items = (Get-Store).GetDefaultFolder(6).Items
  $items.Sort('[ReceivedTime]', $true)
  return $items.GetFirst()
}
function Get-Sender($m) {
  $addr = $m.SenderEmailAddress
  if ($m.SenderEmailType -eq 'EX') {
    try { $addr = $m.Sender.GetExchangeUser().PrimarySmtpAddress } catch {}
  }
  return $addr
}
function Fmt($d) { ([datetime]$d).ToString('yyyy-MM-dd HH:mm') }

function Read-Mail($folderId) {
  $folder = (Get-Store).GetDefaultFolder($folderId)
  $items = $folder.Items
  $timeField = if ($folderId -eq 5) { 'SentOn' } else { 'ReceivedTime' }
  $items.Sort("[$timeField]", $true)
  $cutoff = (Get-Date).Date.AddDays(-$Days)
  $list = @()
  foreach ($m in $items) {
    if ($m.Class -ne 43) { continue }          # 메일만 (회의 요청, 보고서 제외)
    if ($m.$timeField -lt $cutoff) { break }
    $row = [ordered]@{
      id          = $m.EntryID
      time        = Fmt $m.$timeField
      from        = $m.SenderName
      fromAddress = Get-Sender $m
      to          = $m.To
      cc          = $m.CC
      subject     = $m.Subject
      unread      = $m.UnRead
      attachments = @($m.Attachments | ForEach-Object { $_.FileName })
      conversation = $m.ConversationTopic
    }
    if ($Body) { $row.body = $m.Body }
    $list += $row
  }
  Emit @{ folder = $folder.Name; account = (Get-Store).DisplayName; since = Fmt $cutoff; count = $list.Count; mails = $list }
}

switch ($Command) {
  'status' {
    $i = 0
    $accounts = @()
    foreach ($a in $ns.Accounts) {
      $i++
      $kind = if ($a.AccountType -eq 0) { 'Exchange/Outlook.com' } elseif ($a.AccountType -eq 1) { 'IMAP' } else { "type $($a.AccountType)" }
      $accounts += [ordered]@{ number = $i; address = $a.SmtpAddress; kind = $kind; isDefault = ($a.DeliveryStore.StoreID -eq $ns.DefaultStore.StoreID) }
    }
    $last = Get-Latest
    Emit ([ordered]@{
      accounts      = $accounts
      inboxCount    = (Get-Store).GetDefaultFolder(6).Items.Count
      latestMail    = if ($last) { Fmt $last.ReceivedTime } else { $null }
      latestSubject = if ($last) { $last.Subject } else { $null }
      windowOpen    = [bool]$ol.ActiveExplorer()
      connected     = Get-Connected
      note          = '창이 닫혀 있거나 connected 가 false 면 저장된 옛 메일만 보인다. sync 를 먼저 돌린다.'
    })
  }
  'sync' {
    $inbox = (Get-Store).GetDefaultFolder(6)
    $before = $inbox.Items.Count
    if (-not $ol.ActiveExplorer()) { $inbox.Display() }      # 창이 없으면 서버에 붙지 않는다
    for ($k = 0; $k -lt 15 -and -not (Get-Connected); $k++) { Start-Sleep 2 }
    foreach ($so in $ns.SyncObjects) { $so.Start() }
    Start-Sleep 15
    $last = Get-Latest
    Emit ([ordered]@{
      connected  = Get-Connected
      inboxBefore = $before
      inboxAfter = $inbox.Items.Count
      latestMail = if ($last) { Fmt $last.ReceivedTime } else { $null }
      latestSubject = if ($last) { $last.Subject } else { $null }
    })
  }
  'inbox' { Read-Mail 6 }
  'sent' { Read-Mail 5 }
  'calendar' {
    $items = (Get-Store).GetDefaultFolder(9).Items
    $items.IncludeRecurrences = $true
    $items.Sort('[Start]')
    $from = (Get-Date).Date
    $to = $from.AddDays($Days)
    $filter = "[Start] >= '" + $from.ToString('g') + "' AND [Start] < '" + $to.ToString('g') + "'"
    $list = @()
    foreach ($e in $items.Restrict($filter)) {
      $list += [ordered]@{
        start = Fmt $e.Start; end = Fmt $e.End; subject = $e.Subject
        location = $e.Location; allDay = $e.AllDayEvent; organizer = $e.Organizer
      }
    }
    Emit @{ from = Fmt $from; to = Fmt $to; count = $list.Count; events = $list }
  }
  'attachments' {
    if (-not $Id -or -not $Out) { Fail 'attachments 는 -Id 와 -Out 이 필요하다.' }
    $m = $ns.GetItemFromID($Id)
    New-Item -ItemType Directory -Force -Path $Out | Out-Null
    $saved = @()
    foreach ($a in $m.Attachments) {
      $p = Join-Path (Resolve-Path $Out) $a.FileName
      $a.SaveAsFile($p)
      $saved += $p
    }
    Emit @{ subject = $m.Subject; saved = $saved }
  }
  'draft' {
    if (-not $Id -or -not $BodyFile) { Fail 'draft 는 -Id 와 -BodyFile 이 필요하다.' }
    $text = Get-Content -Raw -Encoding UTF8 $BodyFile
    $r = $ns.GetItemFromID($Id).Reply()
    $r.Body = $text + "`r`n`r`n" + $r.Body
    $r.Save()                                   # 임시 보관함에 둔다. Send 는 부르지 않는다.
    Emit @{ ok = $true; savedTo = '임시 보관함'; subject = $r.Subject; to = $r.To }
  }
  'event' {
    if (-not $Subject -or -not $Start) { Fail 'event 는 -Subject 와 -Start 가 필요하다.' }
    $e = (Get-Store).GetDefaultFolder(9).Items.Add(1)
    $e.Subject = $Subject
    $e.Start = [datetime]$Start
    $e.Duration = $Minutes
    if ($Location) { $e.Location = $Location }
    if ($BodyFile) { $e.Body = Get-Content -Raw -Encoding UTF8 $BodyFile }
    $e.Save()
    Emit @{ ok = $true; subject = $e.Subject; start = Fmt $e.Start; end = Fmt $e.End }
  }
  default { Fail "모르는 명령: $Command" }
}

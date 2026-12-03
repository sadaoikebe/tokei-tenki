# こえの ファイル（voice/*.wav）を つくる。
# Windows の「日本語」の読み上げ音声（Microsoft Haruka Desktop）が必要。
# つかいかた: powershell -ExecutionPolicy Bypass -File tools\make-voice.ps1
# index.html の ANN / CLIPS と 名前（id）を あわせること。

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Speech

$clips = [ordered]@{
  # じこくの おしらせ
  't0700' = 'おはよう！7時です。出発まで、あと1時間。'
  't0715' = '7時15分です。顔を洗おう。'
  't0720' = '7時20分です。朝ごはんを食べよう。'
  't0730' = '7時30分です。出発まで、あと30分。'
  't0740' = '7時40分です。服を着替えよう。'
  't0745' = '7時45分です。あと15分。髪の毛をとかそう。'
  't0750' = 'あと10分。持ち物を確認しよう。'
  't0755' = 'あと5分。そろそろ、くつをはこう。'
  't0758' = 'あと2分！'
  't0759' = 'あと1分！'
  't0800' = '8時です。いってらっしゃい！'
  # てんき（つなげて つかう）
  'tenki'    = '今日の天気は、'
  'hare'     = '晴れ'
  'kumori'   = '曇り'
  'ame'      = '雨'
  'yuki'     = '雪'
  'kaminari' = '雷'
  'nochi'    = 'のち'
  'kasa'     = '傘を持っていこう。'
  'kyoukasa' = '今日は、傘を持っていこう。'
}

$dir = Join-Path (Split-Path $PSScriptRoot -Parent) 'voice'
New-Item -ItemType Directory -Force $dir | Out-Null

$s = New-Object System.Speech.Synthesis.SpeechSynthesizer
$s.SelectVoice('Microsoft Haruka Desktop')
$s.Rate = -1
$fmt = New-Object System.Speech.AudioFormat.SpeechAudioFormatInfo 22050, ([System.Speech.AudioFormat.AudioBitsPerSample]::Sixteen), ([System.Speech.AudioFormat.AudioChannel]::Mono)

foreach ($k in $clips.Keys) {
  $path = Join-Path $dir "$k.wav"
  $s.SetOutputToWaveFile($path, $fmt)
  $s.Speak($clips[$k])
  $s.SetOutputToNull()
  '{0,-10} {1,7:N0} bytes  {2}' -f $k, (Get-Item $path).Length, $clips[$k]
}
$s.Dispose()

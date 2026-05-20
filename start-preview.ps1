$port = 5200
$ip = (
  Get-NetIPAddress -AddressFamily IPv4 |
  Where-Object { $_.IPAddress -ne '127.0.0.1' -and $_.PrefixOrigin -ne 'WellKnown' } |
  Select-Object -First 1 -ExpandProperty IPAddress
)

if (-not $ip) {
  $ip = "localhost"
}

Write-Host ""
Write-Host "520 告白网站预览地址"
Write-Host "电脑打开: http://localhost:$port"
Write-Host "手机打开: http://$ip`:$port"
Write-Host "手机和电脑需要连接同一个 Wi-Fi"
Write-Host ""

node .\server.js

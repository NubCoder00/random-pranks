
$ip = Read-Host "Enter the IP address of PC YYY"
$secret = "Prank123"

try {
    $client = [System.Net.Sockets.TcpClient]::new()
    $client.Connect($ip, 5050)

    $writer = [System.IO.StreamWriter]::new($client.GetStream())
    $writer.WriteLine("SHUTDOWN|$secret")
    $writer.Flush()

    $writer.Dispose()
    $client.Close()

    Write-Host "Trigger sent!"
}
catch {
    Write-Host "Could not connect. Check the IP and receiver."
}

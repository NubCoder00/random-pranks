#save this on the controller end. MAKE SURE TO CHANGE IP
$ip = "192.168.1.105"

$client = [System.Net.Sockets.TcpClient]::new()
$client.Connect($ip, 5050)

$writer = [System.IO.StreamWriter]::new($client.GetStream())
$writer.AutoFlush = $true

$writer.WriteLine("MATRIX")

$client.Close()

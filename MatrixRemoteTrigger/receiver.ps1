#Save this on the receiver end. MAKE SURE TO CHANGE START-PROCESS
$listener = [System.Net.Sockets.TcpListener]::new(5050)
$listener.Start()

while ($true) {
    $client = $listener.AcceptTcpClient()
    $reader = [System.IO.StreamReader]::new($client.GetStream())

    if ($reader.ReadLine() -eq "MATRIX") {
        Start-Process "C:\Pranks\matrix.bat"
    }

    $client.Close()
}

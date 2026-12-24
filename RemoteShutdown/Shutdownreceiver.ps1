
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$port = 5050
$secret = "Prank123"

$listener = [System.Net.Sockets.TcpListener]::new(
    [System.Net.IPAddress]::Any, $port
)

try {
    $listener.Start()
    Write-Host "Prank receiver ready on port $port"
    Write-Host "Waiting for your trigger... Press Ctrl+C to stop."

    $client = $listener.AcceptTcpClient()
    $reader = [System.IO.StreamReader]::new($client.GetStream())
    $message = $reader.ReadLine()
    $reader.Dispose()
    $client.Close()

    if ($message -eq "SHUTDOWN|$secret") {
        Write-Host "Trigger received!"

        $form = New-Object Windows.Forms.Form
        $form.FormBorderStyle = "None"
        $form.WindowState = "Maximized"
        $form.TopMost = $true
        $form.BackColor = [Drawing.Color]::FromArgb(0,120,215)
        $form.KeyPreview = $true

        $title = New-Object Windows.Forms.Label
        $title.Text = "Shutting down"
        $title.ForeColor = [Drawing.Color]::White
        $title.Font = New-Object Drawing.Font("Segoe UI",26)
        $title.AutoSize = $true
        $title.Location = New-Object Drawing.Point(100,150)
        $form.Controls.Add($title)

        $subtitle = New-Object Windows.Forms.Label
        $subtitle.Text = "Please wait"
        $subtitle.ForeColor = [Drawing.Color]::White
        $subtitle.Font = New-Object Drawing.Font("Segoe UI",13)
        $subtitle.AutoSize = $true
        $subtitle.Location = New-Object Drawing.Point(105,220)
        $form.Controls.Add($subtitle)

        $script:seconds = 0
        $script:dots = 0

        $timer = New-Object Windows.Forms.Timer
        $timer.Interval = 500

        $timer.Add_Tick({
            $script:seconds++
            $script:dots = ($script:dots + 1) % 4
            $subtitle.Text = "Please wait" + ("." * $script:dots)

            if ($script:seconds -ge 20) {
                $timer.Stop()
                $title.Text = "Shutdown simulation complete"
                $subtitle.Text = "No actual shutdown occurred. Press Esc to exit."
            }
        })

        $form.Add_KeyDown({
            if ($_.KeyCode -eq "Escape") {
                $timer.Stop()
                $form.Close()
            }
        })

        $form.Add_FormClosing({ $timer.Stop() })
        $timer.Start()
        [void]$form.ShowDialog()
    }
    else {
        Write-Host "Invalid trigger. Nothing happened."
    }
}
finally {
    $listener.Stop()
}

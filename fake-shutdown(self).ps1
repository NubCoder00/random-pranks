#Same as fake-restart. Press esc to exit.
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object Windows.Forms.Form
$form.FormBorderStyle = "None"
$form.WindowState = "Maximized"
$form.TopMost = $true
$form.BackColor = [Drawing.Color]::FromArgb(0, 120, 215)
$form.KeyPreview = $true

$title = New-Object Windows.Forms.Label
$title.Text = "Shutting down"
$title.ForeColor = [Drawing.Color]::White
$title.Font = New-Object Drawing.Font("Segoe UI", 26)
$title.AutoSize = $true
$title.Location = New-Object Drawing.Point(100, 150)
$form.Controls.Add($title)

$subtitle = New-Object Windows.Forms.Label
$subtitle.Text = "Please wait"
$subtitle.ForeColor = [Drawing.Color]::White
$subtitle.Font = New-Object Drawing.Font("Segoe UI", 13)
$subtitle.AutoSize = $true
$subtitle.Location = New-Object Drawing.Point(105, 220)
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
        $subtitle.Text = "Git gud. Press Esc nub."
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

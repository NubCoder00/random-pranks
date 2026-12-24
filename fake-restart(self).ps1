#use:  powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -File ".\fake-restart.ps1" // in powershell. Being in dir helps. 
#Esc to exit.
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object Windows.Forms.Form
$form.FormBorderStyle = "None"
$form.WindowState = "Maximized"
$form.TopMost = $true
$form.BackColor = [Drawing.Color]::FromArgb(0, 120, 215)
$form.KeyPreview = $true

$title = New-Object Windows.Forms.Label
$title.Text = "Restarting"
$title.ForeColor = [Drawing.Color]::White
$title.Font = New-Object Drawing.Font("Segoe UI", 30)
$title.AutoSize = $true
$title.Location = New-Object Drawing.Point(100, 120)
$form.Controls.Add($title)

$percent = New-Object Windows.Forms.Label
$percent.Text = "0% complete"
$percent.ForeColor = [Drawing.Color]::White
$percent.Font = New-Object Drawing.Font("Segoe UI", 18)
$percent.AutoSize = $true
$percent.Location = New-Object Drawing.Point(105, 190)
$form.Controls.Add($percent)

$hint = New-Object Windows.Forms.Label
$hint.Text = "Your PC will restart shortly. (SIMULATION)"
$hint.ForeColor = [Drawing.Color]::White
$hint.Font = New-Object Drawing.Font("Segoe UI", 11)
$hint.AutoSize = $true
$hint.Location = New-Object Drawing.Point(105, 245)
$form.Controls.Add($hint)

$timer = New-Object Windows.Forms.Timer
$timer.Interval = 250
$script:i = 0

$timer.Add_Tick({
    $script:i += 1
    $percent.Text = "$($script:i)% complete"

    if ($script:i -ge 100) {
        $timer.Stop()
        $title.Text = "Restarting"
        $percent.Text = "100% complete"
        $hint.Text = "Skill issue."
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

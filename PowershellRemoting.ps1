If you want to send commands on your pc to another's you can hack or, with their co-operation, use powershell remoting.
STEP 1-on their pc run:
Enable-PSRemoting -Force
STEP 2-on your pc:
Test-Connection 192.168.1.105 -Count 2   //replace IP to theirs
STEP 3:
Enter-PSSession -ComputerName 192.168.1.105 -Credential (Get-Credential)   //replace IP
//Type username and pwd and you are now controlling their pc and you can launch files

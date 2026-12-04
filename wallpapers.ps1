$Folder = "C:\TAPETY"

$Acl = Get-Acl -Path $Folder

$Acl.SetAccessRuleProtection($true, $false)

$Acl.Access | ForEach-Object { $Acl.RemoveAccessRule($_) } | Out-Null

$AdminSid  = New-Object System.Security.Principal.SecurityIdentifier("S-1-5-32-544")
$SystemSid = New-Object System.Security.Principal.SecurityIdentifier("S-1-5-18")
$UsersSid  = New-Object System.Security.Principal.SecurityIdentifier("S-1-5-32-545")

$RuleAdmin  = New-Object System.Security.AccessControl.FileSystemAccessRule($AdminSid,  "FullControl",    "ContainerInherit,ObjectInherit", "None", "Allow")
$RuleSystem = New-Object System.Security.AccessControl.FileSystemAccessRule($SystemSid, "FullControl",    "ContainerInherit,ObjectInherit", "None", "Allow")
$RuleUsers  = New-Object System.Security.AccessControl.FileSystemAccessRule($UsersSid,  "ReadAndExecute", "ContainerInherit,ObjectInherit", "None", "Allow")

$Acl.AddAccessRule($RuleAdmin)
$Acl.AddAccessRule($RuleSystem)
$Acl.AddAccessRule($RuleUsers)
Set-Acl -Path $Folder -AclObject $Acl

icacls "$Folder\*" /reset /t /c

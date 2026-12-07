# Schedules a folder tree for deletion at the next reboot (MoveFileEx with MOVEFILE_DELAY_UNTIL_REBOOT).
# Called by uninstall.bat when some files are mapped by running programs. Needs administrator rights.
# The path is passed as -Path. Files are listed before their folders so they are removed first.
param(
    [Parameter(Mandatory = $true)]
    [string]$Path
)

$sig = '[DllImport("kernel32.dll", SetLastError = true, CharSet = CharSet.Unicode)] public static extern bool MoveFileEx(string existing, string target, int flags);'
Add-Type -MemberDefinition $sig -Name Win -Namespace HjiUninstall

$DELAY_UNTIL_REBOOT = 4
# PowerShell turns $null into an empty string for string parameters, but MoveFileEx needs a real NULL.
$nullTarget = [NullString]::Value

if (-not (Test-Path -LiteralPath $Path)) {
    Write-Output "nothing to do: $Path"
    exit 0
}

$items = Get-ChildItem -LiteralPath $Path -Recurse -Force | Sort-Object { $_.FullName.Length } -Descending
foreach ($item in $items) {
    $ok = [HjiUninstall.Win]::MoveFileEx($item.FullName, $nullTarget, $DELAY_UNTIL_REBOOT)
    Write-Output ("scheduled={0} err={1} {2}" -f $ok, [Runtime.InteropServices.Marshal]::GetLastWin32Error(), $item.FullName)
}
$ok = [HjiUninstall.Win]::MoveFileEx($Path, $nullTarget, $DELAY_UNTIL_REBOOT)
Write-Output ("scheduled={0} err={1} {2}" -f $ok, [Runtime.InteropServices.Marshal]::GetLastWin32Error(), $Path)
exit 0

param(
    [string]$ServerName = "DC-SERVER",
    [string]$OUName = "TestUsers",
    [string]$SiteName = "TestSite",
    [string]$SitePath = "C:\WebSite"
)

# Преименовање рачунара (треба Administrator)
try {
    Rename-Computer -NewName $ServerName -Force -ErrorAction Stop
    Write-Host "Computer renamed to $ServerName. Restart needed for changes."
} catch {
    Write-Warning "Cannot rename computer. Run PowerShell as Administrator."
}

# Симулирана OU (фолдер)
$ouPath = "C:\$OUName"
if (!(Test-Path $ouPath)) {
    New-Item -Path $ouPath -ItemType Directory -Force
    Write-Host "Created OU folder at $ouPath"
}

# Симулирани корисници (текст фајлови)
1..3 | ForEach-Object {
    $userFile = "$ouPath\TestUser$_.txt"
    "Username: TestUser$_`nPassword: P@ssw0rd123" | Out-File $userFile
    Write-Host "Created test user file: $userFile"
}

# IIS сајт (ако је IIS инсталиран)
if (Get-Command -Name Import-Module -ErrorAction SilentlyContinue) {
    try {
        Import-Module WebAdministration -ErrorAction Stop

        # Креирање фолдер и index.html
        if (!(Test-Path $SitePath)) { New-Item $SitePath -ItemType Directory -Force }
        "<h1>Server Ready</h1>" | Out-File "$SitePath\index.html"

        # Креирање новог веб сајта ако не постоји
        if (!(Get-Website -Name $SiteName -ErrorAction SilentlyContinue)) {
            New-Website -Name $SiteName -Port 80 -PhysicalPath $SitePath
            Write-Host "IIS website '$SiteName' created at $SitePath"
        } else {
            Write-Host "IIS website '$SiteName' already exists"
        }

    } catch {
        Write-Warning "IIS module not found. Install IIS to create website."
    }
} else {
    Write-Warning "Cannot check IIS. PowerShell WebAdministration module not available."
}

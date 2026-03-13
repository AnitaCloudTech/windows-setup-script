# windows-setup-script
# Setup Script for Windows 10/11

**Autor:** Anita Mijatović

## Opis

Ova PowerShell skripta je namenjena za testiranje i učenje na Windows 10/11.  
Omogućava:

- Preimenovanje računara (potrebna Administrator privilegija)
- Kreiranje “simuliranog” OU (organizacione jedinice) kao foldera
- Kreiranje test korisnika kao tekst fajlova u OU folderu
- Kreiranje IIS web sajta (ako je IIS instaliran)

**Napomena:**  
- Skripta ne funkcioniše za Active Directory, jer AD DS i `Install-WindowsFeature` postoje samo na Windows Server-u.  
- Za kreiranje IIS sajta potrebno je prethodno instalirati IIS preko Windows Features.

## Korišćenje

Pokrenuti PowerShell kao Administrator:

```powershell
.\setup.ps1 -ServerName DC01 -OUName TestUsers -SiteName TestSite
```

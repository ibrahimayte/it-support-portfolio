Import-Module ActiveDirectory

$searchBase = 'OU=ENTREPRISE-YTECOLY,DC=ytecoly,DC=com'
$ou = Get-ADOrganizationalUnit -SearchBase $searchBase -Filter "Name -eq 'Utilisateurs'"
$csvPath = Join-Path $PSScriptRoot 'nouveaux_employes.csv'
$users = Import-Csv -Path $csvPath

foreach ($u in $users) {
    $existingUser = Get-ADUser -Filter "SamAccountName -eq '$($u.SamAccountName)'"

    if (-not $existingUser) {
        $pwd = Read-Host "Saisir le mot de passe initial pour $($u.SamAccountName)" -AsSecureString
        New-ADUser -Name "$($u.Prenom) $($u.Nom)" `
                   -GivenName $u.Prenom `
                   -Surname $u.Nom `
                   -SamAccountName $u.SamAccountName `
                   -UserPrincipalName "$($u.SamAccountName)@ytecoly.com" `
                   -Path $ou.DistinguishedName `
                   -AccountPassword $pwd `
                   -ChangePasswordAtLogon $true `
                   -Enabled $true
        Write-Host "OK : $($u.SamAccountName) créé" -ForegroundColor Green
    } else {
        Write-Host "INFO : $($u.SamAccountName) existe déjà" -ForegroundColor Yellow
    }

    $groupMember = Get-ADGroupMember -Identity $u.Groupe |
        Where-Object { $_.SamAccountName -eq $u.SamAccountName }
    if (-not $groupMember) {
        Add-ADGroupMember -Identity $u.Groupe -Members $u.SamAccountName
        Write-Host "OK : $($u.SamAccountName) ajouté à $($u.Groupe)" -ForegroundColor Green
    }
}

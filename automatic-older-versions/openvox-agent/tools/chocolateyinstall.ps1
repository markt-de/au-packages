$packageName = 'openvox-agent'


$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSI'
  url64          = 'https://downloads.voxpupuli.org/windows/openvox8/openvox-agent-8.34.0-x64.msi'
  checksum64     = '7e22dcd3c8ab1517c4d042420970b536eaf99bd26d8087572e796cecd04ceddc'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  silentArgs     = "/qn /norestart /l*v `"$($env:TEMP)\$($env:ChocolateyPackageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs

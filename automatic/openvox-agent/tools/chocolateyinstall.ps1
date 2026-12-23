$packageName = 'openvox-agent'


$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSI'
  url64          = 'https://downloads.voxpupuli.org/windows/openvox9/openvox-agent-9.5.0-x64.msi'
  checksum64     = '558fa69fdc58037c3497dff22d5e0d652b0553ed3d79a8a8610dd5435cce9f60'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  silentArgs     = "/qn /norestart /l*v `"$($env:TEMP)\$($env:ChocolateyPackageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs

$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  url           = 'http://static.infomaniak.ch/photofiltre/utils/pfsx-setup-fr-10.14.1.exe'
  checksum      = 'DBAE1D55607200169A5D4183039202D0731E8C003BCAE8F7906A3294A479E0C0'
  checksumType  = 'sha256'
  silentArgs   = '/S'
}

Install-ChocolateyPackage @packageArgs

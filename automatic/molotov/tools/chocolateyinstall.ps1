$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  url64bit      = 'https://desktop-auto-upgrade.molotov.tv/win/x64/MolotovSetup-4.4.4.exe'
  checksum64    = 'bae9f8bfbdc53f32b220e071d874eaa805ceb00ab71efa8811e37c16f01b65f9'
  checksumType64 = 'sha256'
  silentArgs    = '--silent'
}

Install-ChocolateyPackage @packageArgs

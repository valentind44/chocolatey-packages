import-module au

$downloads = 'https://desktop-app.molotov.tv/stable/win32/x64'

function global:au_GetLatest {
    # Each line reads "<sha1> Molotov-<version>-full.nupkg <size>"
    $releases = (New-Object System.Net.WebClient).DownloadString("$downloads/RELEASES")
    $version = [regex]::Matches($releases, 'Molotov-([\d.]+)-full\.nupkg') |
        ForEach-Object { [version]$_.Groups[1].Value } | Sort-Object | Select-Object -Last 1
    if (!$version) { throw "No version found in $downloads/RELEASES" }
    @{
       URL64   = "$downloads/Molotov-$version%20Setup.exe"
       Version = "$version"
    }
}

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyinstall.ps1" = @{
          "(url64bit\s*=\s*)('.*')"      = "`$1'$($Latest.URL64)'"
		  "(checksum64\s*=\s*)('.*')"      = "`$1'$($Latest.Checksum64)'"
        }
    }
}

update -ChecksumFor 64

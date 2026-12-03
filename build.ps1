# Compila el proyecto y genera:
#   dist/sistema-reservas-hotel.jar  (ejecutable de escritorio, junto con dist/lib)
#   docs/app/                        (archivos que usa la versión web en GitHub Pages)
# Requisitos: JDK 8 o superior (java, javac y jar en el PATH).

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$out = Join-Path $root 'build/classes'
$dist = Join-Path $root 'dist'
$web = Join-Path $root 'docs/app'
$jarName = 'sistema-reservas-hotel.jar'
$libs = Get-ChildItem (Join-Path $root 'lib') -Filter *.jar

Remove-Item -Recurse -Force $out, $dist -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $out, (Join-Path $dist 'lib'), (Join-Path $web 'lib') | Out-Null

$sources = Get-ChildItem (Join-Path $root 'src') -Recurse -Filter *.java | ForEach-Object FullName
$cp = ($libs | ForEach-Object FullName) -join [IO.Path]::PathSeparator
& javac --release 8 -nowarn -encoding UTF-8 -cp $cp -d $out @sources
if ($LASTEXITCODE -ne 0) { throw 'Error al compilar' }

# recursos (imágenes y script de la base de datos)
Get-ChildItem (Join-Path $root 'src') -Recurse -File |
    Where-Object { $_.Extension -notin '.java', '.form' } |
    ForEach-Object {
        $rel = $_.FullName.Substring((Join-Path $root 'src').Length + 1)
        $dest = Join-Path $out $rel
        New-Item -ItemType Directory -Force (Split-Path $dest) | Out-Null
        Copy-Item $_.FullName $dest
    }

$manifest = Join-Path $root 'build/MANIFEST.MF'
$classPath = ($libs | ForEach-Object { "lib/$($_.Name)" }) -join ' '
"Main-Class: Cliente.Hotel`nClass-Path: $classPath`n" | Set-Content -Encoding ascii $manifest

& jar cfm (Join-Path $dist $jarName) $manifest -C $out .
if ($LASTEXITCODE -ne 0) { throw 'Error al crear el jar' }

$libs | Copy-Item -Destination (Join-Path $dist 'lib')
Copy-Item (Join-Path $dist $jarName) $web
$libs | Copy-Item -Destination (Join-Path $web 'lib')

Write-Host "Listo: dist/$jarName y docs/app/"

# Alternativa a Eclipse: abre la aplicación usando el JDK instalado.
$ErrorActionPreference = 'Stop'
$proyecto = $PSScriptRoot
$compilador = $null
$javaApp = $null
if ($env:JAVA_HOME -and (Test-Path -LiteralPath (Join-Path $env:JAVA_HOME 'bin\javac.exe'))) {
    $compilador = Join-Path $env:JAVA_HOME 'bin\javac.exe'
    $javaApp = Join-Path $env:JAVA_HOME 'bin\java.exe'
} elseif (Get-Command javac.exe -ErrorAction SilentlyContinue) {
    # javac puede ser un acceso de Oracle en javapath, no necesariamente jdk\bin.
    $compilador = (Get-Command javac.exe).Source
    $javaApp = Join-Path (Split-Path $compilador -Parent) 'java.exe'
} else {
    $rutaJava = Join-Path $env:ProgramFiles 'Java'
    if (Test-Path -LiteralPath $rutaJava) {
        $jdkCandidato = Get-ChildItem -LiteralPath $rutaJava -Directory -Filter 'jdk-*' |
            Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'bin\javac.exe') } |
            Sort-Object Name -Descending | Select-Object -First 1 -ExpandProperty FullName
        if ($jdkCandidato) {
            $compilador = Join-Path $jdkCandidato 'bin\javac.exe'
            $javaApp = Join-Path $jdkCandidato 'bin\java.exe'
        }
    }
}
if (-not $compilador -or -not $javaApp -or -not (Test-Path -LiteralPath $javaApp)) {
    throw 'Instala o selecciona un JDK 21 o superior. Consulta LEEME.txt.'
}
$versionJdk = (& $compilador -version 2>&1 | Out-String)
if ($versionJdk -notmatch 'javac (\d+)' -or [int]$Matches[1] -lt 21) {
    throw 'Se requiere JDK 21 o superior; revisa JAVA_HOME o la configuración de Eclipse.'
}
$salida = Join-Path $proyecto 'bin'
$bibliotecas = Join-Path $proyecto 'lib'
New-Item -ItemType Directory -Path $salida -Force | Out-Null
$fuentes = Get-ChildItem -LiteralPath (Join-Path $proyecto 'src') -Filter '*.java' -Recurse | Select-Object -ExpandProperty FullName
& $compilador -encoding UTF-8 --release 21 --module-path $bibliotecas --add-modules javafx.controls,javafx.fxml -d $salida $fuentes
if ($LASTEXITCODE -ne 0) { throw 'No se pudo compilar. Revisa el mensaje anterior.' }
$vistaDestino = Join-Path $salida 'coffeshop\view'
New-Item -ItemType Directory -Path $vistaDestino -Force | Out-Null
Copy-Item -LiteralPath (Join-Path $proyecto 'src\coffeshop\view\Main.fxml') -Destination $vistaDestino -Force
Copy-Item -LiteralPath (Join-Path $proyecto 'src\coffeshop\view\estilo.css') -Destination $vistaDestino -Force
Copy-Item -LiteralPath (Join-Path $proyecto "src/coffeshop/service/carta.tsv") -Destination (Join-Path $salida "coffeshop/service/carta.tsv") -Force
Push-Location -LiteralPath $proyecto
try {
    & $javaApp --module-path $bibliotecas --add-modules javafx.controls,javafx.fxml "-Djava.library.path=$bibliotecas" "-Dfile.encoding=UTF-8" -cp "$salida;jdbc/*" coffeshop.Main
} finally { Pop-Location }

$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    if (-not (Get-Command mvn -ErrorAction SilentlyContinue)) {
        throw 'Utiliza Eclipse con Existing Maven Projects o instala Maven para ejecutar este script.'
    }
    & mvn compile dependency:copy-dependencies '-DincludeScope=runtime' '-DoutputDirectory=target/dependencias'
    if ($LASTEXITCODE) { throw 'Revisa la descarga de dependencias y la compilación.' }
    & java --module-path lib --add-modules javafx.controls,javafx.fxml '-Djava.library.path=lib' -cp 'bin;jdbc/*;target/dependencias/*' coffeshop.Main
} finally { Pop-Location }

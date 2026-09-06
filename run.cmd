@echo off
setlocal
cd /d "%~dp0"

if /I "%~1"=="--seal" (
    if not "%~2"=="" (
        echo [SchemaSchlopf seal] FEHLER: usage: run.cmd --seal
        exit /b 2
    )
    cargo run --quiet --release --locked --features take --bin schemaschlopf_take_bootstrap -- --seal
    exit /b %ERRORLEVEL%
)

if /I "%~1"=="--assistant-export" (
    if not "%~2"=="" (
        echo [SchemaSchlopf assistant-export] FEHLER: usage: run.cmd --assistant-export
        exit /b 2
    )
    cargo run --quiet --release --locked --features take --bin schemaschlopf_take_bootstrap -- --assistant-export
    exit /b %ERRORLEVEL%
)

if /I "%~1"=="--take" (
    if not "%~2"=="" (
        echo [SchemaSchlopf take] FEHLER: usage: run.cmd --take
        exit /b 2
    )
    echo [SchemaSchlopf] Rust-Take-Bootstrap wird vorbereitet ...
    cargo run --quiet --release --locked --features take --bin schemaschlopf_take_bootstrap
    exit /b %ERRORLEVEL%
)

cargo run --quiet --release --locked --bin schemaschlopf -- %*
exit /b %ERRORLEVEL%

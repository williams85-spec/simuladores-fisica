@echo off
REM ════════════════════════════════════════════════════════════════════════════
REM  Script de Deploy Automático para GitHub Pages
REM  Simuladores Interativos de Física
REM ════════════════════════════════════════════════════════════════════════════

cls
echo.
echo ╔═══════════════════════════════════════════════════════════════════════╗
echo ║                                                                       ║
echo ║          🚀 DEPLOY AUTOMÁTICO - GitHub Pages                        ║
echo ║                                                                       ║
echo ║     Simuladores Interativos de Física para o Ar                     ║
echo ║                                                                       ║
echo ╚═══════════════════════════════════════════════════════════════════════╝
echo.

REM Verificar se Git está instalado
where git >nul 2>nul
if errorlevel 1 (
    echo ❌ ERRO: Git não está instalado!
    echo.
    echo Para instalar Git, acesse: https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)

echo ✓ Git encontrado!
echo.

REM Pedir informações
echo ════════════════════════════════════════════════════════════════════════
echo CONFIGURAÇÃO NECESSÁRIA
echo ════════════════════════════════════════════════════════════════════════
echo.

set /p GITHUB_USER="👤 Digite seu USERNAME do GitHub: "
set /p GITHUB_TOKEN="🔑 Digite seu TOKEN do GitHub: "
set /p GITHUB_EMAIL="📧 Digite seu EMAIL do GitHub: "

if "%GITHUB_USER%"=="" (
    echo ❌ Erro: Username vazio!
    pause
    exit /b 1
)

echo.
echo ════════════════════════════════════════════════════════════════════════
echo INICIANDO DEPLOY...
echo ════════════════════════════════════════════════════════════════════════
echo.

REM Entrar na pasta do projeto
cd /d "C:\Users\99875\Desktop\Mapas Mentais Física"

if errorlevel 1 (
    echo ❌ Erro: Não consegui acessar a pasta do projeto!
    pause
    exit /b 1
)

echo ✓ Pasta do projeto: OK
echo.

REM Configurar Git
echo [1/5] Configurando Git...
git config --global user.name "%GITHUB_USER%"
git config --global user.email "%GITHUB_EMAIL%"
echo ✓ Git configurado
echo.

REM Inicializar repositório
echo [2/5] Inicializando repositório Git...
if exist .git (
    echo ✓ Repositório já existe
) else (
    git init
    echo ✓ Repositório criado
)
echo.

REM Adicionar arquivos
echo [3/5] Adicionando arquivos...
git add index.html
git add simulacao_mru.html
git add grafico_chuvas_florianopolis.html
git add mapa_mental_2lei_newton.svg
git add README.md
git add GITHUB_SETUP.md
git add ESTRUTURA.txt
git add COMECE_AQUI.txt
git add segunda_lei_newton.md
git add mapa_mental_2lei_newton_visual.txt
echo ✓ Arquivos adicionados
echo.

REM Fazer commit
echo [4/5] Criando commit...
git commit -m "Deploy inicial: Simuladores Interativos de Física"
if errorlevel 1 (
    echo ⚠ Aviso: Commit falhou (possivelmente já existe)
) else (
    echo ✓ Commit criado
)
echo.

REM Adicionar remote
echo [5/5] Conectando ao GitHub...
git remote remove origin >nul 2>nul
git remote add origin "https://%GITHUB_USER%:%GITHUB_TOKEN%@github.com/%GITHUB_USER%/simuladores-fisica.git"
echo ✓ Remote adicionado

REM Fazer push
echo.
echo [EXTRA] Fazendo push para GitHub...
git branch -M main
git push -u origin main

if errorlevel 1 (
    echo.
    echo ⚠ ERRO no push! Possíveis causas:
    echo   - Token inválido ou expirado
    echo   - Repositório não existe
    echo   - Usuário digitado incorretamente
    echo.
    echo Solução:
    echo 1. Acesse: https://github.com/settings/tokens
    echo 2. Crie um novo token com permissão "repo"
    echo 3. Copie o token (você só vê uma vez!)
    echo 4. Rode este script novamente
    echo.
    pause
    exit /b 1
)

echo ✓ Push concluído!
echo.

REM Sucesso!
cls
echo.
echo ╔═══════════════════════════════════════════════════════════════════════╗
echo ║                                                                       ║
echo ║                    ✅ DEPLOY CONCLUÍDO COM SUCESSO!                  ║
echo ║                                                                       ║
echo ╚═══════════════════════════════════════════════════════════════════════╝
echo.
echo 🎉 Seus simuladores estão no ar!
echo.
echo 🌍 Seu site está disponível em:
echo.
echo    https://%GITHUB_USER%.github.io/simuladores-fisica/
echo.
echo ────────────────────────────────────────────────────────────────────────
echo.
echo 📝 Próximos passos:
echo.
echo   1. Aguarde 2-3 minutos para o site processar
echo   2. Acesse a URL acima no seu navegador
echo   3. Clique nos botões dos simuladores
echo   4. Compartilhe com seus alunos/colegas!
echo.
echo 📚 Para atualizar depois:
echo.
echo   - Edite os arquivos .html localmente
echo   - Rode este script novamente
echo   - Seu site será atualizado automaticamente
echo.
echo ────────────────────────────────────────────────────────────────────────
echo.
echo ⭐ Sucesso! Boa sorte com seus simuladores!
echo.
pause

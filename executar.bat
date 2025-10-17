@echo off
echo ====================================
echo Cadastro de Livros - Flutter + Hive
echo ====================================
echo.
echo [1/3] Instalando dependencias...
call flutter pub get
echo.
echo [2/3] Gerando codigo do Hive...
call flutter pub run build_runner build --delete-conflicting-outputs
echo.
echo [3/3] Executando aplicativo...
call flutter run
pause

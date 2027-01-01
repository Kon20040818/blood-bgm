@echo off
rem Uses the toolchain in tools\ when present, otherwise blood on PATH.
cd /d "%~dp0"
if exist tools\llvm\bin\clang.exe set "BLOOD_CC=%~dp0tools\llvm\bin\clang.exe"
set "BLOOD=blood"
if exist tools\blood\bin\blood.exe set "BLOOD=tools\blood\bin\blood.exe"
if not exist out mkdir out
"%BLOOD%" build bgm.main -o out\bgm.exe

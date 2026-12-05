@echo off
REM Descarga MediaPipe y los modelos a la carpeta vendor\ para usar el prototipo SIN internet.
REM Solo hace falta correrlo una vez (con internet).
cd /d "%~dp0"
set V=1.2.2
set CDN=https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@%V%
set MOD=https://storage.googleapis.com/mediapipe-models/pose_landmarker
mkdir vendor\wasm 2>nul
mkdir vendor\modelos 2>nul
curl -L -o vendor\vision_bundle.mjs %CDN%/vision_bundle.mjs
for %%F in (vision_wasm_internal.js vision_wasm_internal.wasm vision_wasm_module_internal.js vision_wasm_module_internal.wasm) do curl -L -o vendor\wasm\%%F %CDN%/wasm/%%F
for %%M in (lite full heavy) do curl -L -o vendor\modelos\pose_landmarker_%%M.task %MOD%/pose_landmarker_%%M/float16/1/pose_landmarker_%%M.task
echo.
echo Listo. Ahora el prototipo funciona sin internet (abrelo con iniciar.bat).
pause

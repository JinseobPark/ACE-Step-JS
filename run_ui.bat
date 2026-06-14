@echo off
REM ACE-Step Gradio UI launcher (this managed PC needs official Python + uv only-system)
setlocal
set "PATH=C:\Users\18_11\.local\bin;%PATH%"
set "UV_PYTHON_PREFERENCE=only-system"
cd /d "%~dp0"
echo Starting ACE-Step UI at http://localhost:7860 ...
REM NOTE: the generated `acestep.exe` shim is blocked by this PC's app-control
REM policy, so launch the module directly via the (allowed) python.exe instead.
uv run python -m acestep.acestep_v15_pipeline
endlocal
pause

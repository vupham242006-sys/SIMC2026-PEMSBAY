@echo off
REM Standalone PEMS-BAY pipeline for native Windows (CMD/PowerShell).
REM Paths are relative to this script's own folder (data\, artifacts\, figs\).
setlocal

cd /d "%~dp0src"

python prep_metr.py || goto :error
python forecast_metr.py 3 || goto :error
python forecast_metr.py 6 || goto :error
python forecast_metr.py 12 || goto :error
python baselines_metr.py || goto :error
python model_compare.py || goto :error
python compare_conformal.py || goto :error
python reliability.py || goto :error
python extras_casestudy.py || goto :error
python predict_incident.py || goto :error
python plots_metr.py || goto :error
python plots_maps.py || goto :error
python plots_workflow.py || goto :error
python plots_arch.py || goto :error
python plots_casestudy.py || goto :error
python plots_compare.py || goto :error
python plots_extra.py || goto :error
python plots_incident_pr.py || goto :error

echo.
echo ^>^>^> DONE. Artifacts: ..\artifacts   Figures: ..\figs
goto :eof

:error
echo.
echo ^>^>^> LOI o buoc tren. Gui lai log loi de debug tiep.
exit /b 1

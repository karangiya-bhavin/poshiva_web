@echo off
echo ========================================================
echo Starting POSHIVA .NET Web Application on IIS Express...
echo ========================================================
echo.
echo Opening browser at http://localhost:8088/Default.aspx ...
start http://localhost:8088/Default.aspx
echo.
"C:\Program Files\IIS Express\iisexpress.exe" /path:"%~dp0" /port:8088 /clr:v4.0
pause

@echo off
cd /d C:\

REM Chrome is launched lazily by the MCP server on first tool call.
REM See browser.ts tryLaunchChromeForBrowserURL().

node "\\wsl.localhost\Ubuntu\home\keith\Repos\chrome-devtools-mcp\build\src\bin\chrome-devtools-mcp.js" --browserUrl http://127.0.0.1:9222

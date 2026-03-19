@echo off
chcp 65001 >nul
echo.
echo ========================================
echo     监理助手小程序 - GitHub上传助手
echo ========================================
echo.

:menu
echo 请选择上传方法：
echo.
echo [1] 使用GitHub网页上传（推荐）
echo [2] 使用GitHub Desktop上传
echo [3] 使用Git命令行上传
echo [4] 查看文件准备情况
echo [5] 测试GitHub连接
echo [6] 退出
echo.
set /p choice=请输入选择（1-6）：

if "%choice%"=="1" goto web_upload
if "%choice%"=="2" goto desktop_upload
if "%choice%"=="3" goto git_upload
if "%choice%"=="4" goto check_files
if "%choice%"=="5" goto test_connection
if "%choice%"=="6" goto exit

echo 无效选择，请重新输入
goto menu

:web_upload
echo.
echo ========================================
echo     方法一：GitHub网页上传指导
echo ========================================
echo.
echo 操作步骤：
echo 1. 访问 https://github.com
echo 2. 登录账号：1101241393@qq.com
echo 3. 进入仓库：jianli-zhushou
echo 4. 点击 "Add file" → "Upload files"
echo 5. 打开文件资源管理器
echo 6. 导航到：%cd%\jianli-zhushou
echo 7. 全选所有文件，拖拽到GitHub页面
echo 8. 填写提交信息："添加监理助手小程序完整代码"
echo 9. 点击 "Commit changes"
echo.
echo 按任意键打开文件夹...
pause >nul
explorer "%cd%\jianli-zhushou"
goto menu

:desktop_upload
echo.
echo ========================================
echo     方法二：GitHub Desktop上传
echo ========================================
echo.
echo 需要安装GitHub Desktop：
echo 1. 下载：https://desktop.github.com/
echo 2. 安装并登录
echo 3. 克隆仓库：https://github.com/18295208813/jianli-zhushou
echo 4. 复制本文件夹中的文件到克隆的仓库
echo 5. 在GitHub Desktop中提交并推送
echo.
echo 按任意键返回菜单...
pause >nul
goto menu

:git_upload
echo.
echo ========================================
echo     方法三：Git命令行上传
echo ========================================
echo.
echo 需要先安装Git：https://git-scm.com/download/win
echo.
echo 安装后，运行以下命令：
echo.
echo cd "%cd%\jianli-zhushou"
echo git init
echo git add .
echo git commit -m "添加监理助手小程序完整代码"
echo git remote add origin https://github.com/18295208813/jianli-zhushou.git
echo git push -u origin main
echo.
echo 按任意键复制命令到剪贴板...
pause >nul
echo cd "%cd%\jianli-zhushou" | clip
echo git init | clip
echo git add . | clip
echo git commit -m "添加监理助手小程序完整代码" | clip
echo git remote add origin https://github.com/18295208813/jianli-zhushou.git | clip
echo git push -u origin main | clip
echo 命令已复制到剪贴板！
echo.
pause
goto menu

:check_files
echo.
echo ========================================
echo     文件准备情况检查
echo ========================================
echo.
echo 正在检查文件...
echo.

if exist "jianli-zhushou\app.js" (
    echo ✅ app.js - 小程序入口文件
) else (
    echo ❌ app.js - 文件缺失
)

if exist "jianli-zhushou\app.json" (
    echo ✅ app.json - 配置文件
) else (
    echo ❌ app.json - 文件缺失
)

if exist "jianli-zhushou\app.wxss" (
    echo ✅ app.wxss - 全局样式文件
) else (
    echo ❌ app.wxss - 文件缺失
)

if exist "jianli-zhushou\pages" (
    echo ✅ pages/ - 页面文件夹
    dir /b "jianli-zhushou\pages" | find /c /v "" >nul
    for /f %%i in ('dir /b "jianli-zhushou\pages" ^| find /c /v ""') do echo     包含 %%i 个页面
) else (
    echo ❌ pages/ - 文件夹缺失
)

if exist "jianli-zhushou\utils" (
    echo ✅ utils/ - 工具函数文件夹
    dir /b "jianli-zhushou\utils" | find /c /v "" >nul
    for /f %%i in ('dir /b "jianli-zhushou\utils" ^| find /c /v ""') do echo     包含 %%i 个工具文件
) else (
    echo ❌ utils/ - 文件夹缺失
)

echo.
echo 文件检查完成！
echo 按任意键查看文件列表...
pause >nul
echo.
echo 文件列表：
dir /s /b "jianli-zhushou\*" | find /c /v ""
echo 个文件准备就绪
echo.
pause
goto menu

:test_connection
echo.
echo ========================================
echo     GitHub连接测试
echo ========================================
echo.
echo 正在测试GitHub连接...
echo.

ping -n 2 github.com >nul
if errorlevel 1 (
    echo ❌ GitHub连接失败！
    echo.
    echo 解决方案：
    echo 1. 检查网络连接
    echo 2. 尝试使用镜像站：https://github.91chi.fun/
    echo 3. 等待网络恢复
    echo 4. 使用手机热点
) else (
    echo ✅ GitHub可以连接！
    echo.
    echo 网络正常，可以开始上传！
)

echo.
echo 按任意键返回菜单...
pause >nul
goto menu

:exit
echo.
echo 感谢使用GitHub上传助手！
echo 文件已准备就绪，网络恢复后即可上传。
echo.
echo 保存位置：%cd%
echo.
pause
exit
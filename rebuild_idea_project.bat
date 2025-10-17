@echo off

rem 清理IDEA项目配置和构建目录的批处理脚本

echo 开始清理IDEA项目配置...

rem 检查并关闭所有IDEA实例的提示
echo 请确保已关闭所有IntelliJ IDEA实例!
pause

rem 删除.idea目录
if exist ".idea" (
    echo 删除.idea目录...
    rmdir /s /q ".idea"
)

rem 删除target目录
if exist "target" (
    echo 删除target目录...
    rmdir /s /q "target"
)

rem 删除out目录（如果存在）
if exist "out" (
    echo 删除out目录...
    rmdir /s /q "out"
)

rem 执行Maven清理和编译
echo 执行Maven清理和编译...
mvn clean compile

rem 检查编译是否成功
if %ERRORLEVEL% equ 0 (
    echo Maven编译成功!
    echo.    
    echo 现在请执行以下步骤：
    echo 1. 打开IntelliJ IDEA
    echo 2. 通过 File > Open... 重新打开此项目
    echo 3. 等待Maven依赖下载完成
    echo 4. 确保已安装并启用Lombok插件
    echo 5. 确保已启用注解处理 (File > Settings > Build > Compiler > Annotation Processors)
) else (
    echo Maven编译失败，请检查错误信息!
)

pause
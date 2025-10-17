@echo off

rem 简化版项目清理脚本
echo 开始清理项目...

rem 删除.idea目录
if exist ".idea" (
    echo Deleting .idea directory...
    rmdir /s /q ".idea"
)

rem 删除target目录
if exist "target" (
    echo Deleting target directory...
    rmdir /s /q "target"
)

echo 清理完成。请手动运行以下命令：
cmd.exe /k "cd /d c:\Users\lruri\Desktop\takeaway1 && mvn clean compile"
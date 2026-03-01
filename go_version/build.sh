#!/bin/bash
export CGO_ENABLED=0

echo "开始构建 Windows amd64..."
GOOS=windows GOARCH=amd64 go build -ldflags="-w -s" -o ../release/jiyu_attack_windows_amd64.exe

echo "开始构建 Windows 386 (32位)..."
GOOS=windows GOARCH=386 go build -ldflags="-w -s" -o ../release/jiyu_attack_windows_386.exe

echo "开始构建 Linux amd64..."
GOOS=linux GOARCH=amd64 go build -ldflags="-w -s" -o ../release/jiyu_attack_linux_amd64

echo "开始构建 Linux arm64..."
GOOS=linux GOARCH=arm64 go build -ldflags="-w -s" -o ../release/jiyu_attack_linux_arm64

echo "构建完成。生成文件位于项目根目录的 release/ 文件夹下。"
ls -la ../release/

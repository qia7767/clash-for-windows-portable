# Clash for Windows 0.20.39 便携版

基于 Clash for Windows 0.20.39 发布包修改并重新打包的非官方版本，提供 Windows x64 和 Linux x64。并非原作者完整源码构建。

## 下载和使用

从 Releases 下载对应平台的压缩包，解压到可写目录：

- Windows：运行 `Clash for Windows.exe`。
- Linux：运行 `cfw`，例如 `./cfw`。

压缩包不包含个人订阅和配置。首次运行后可自行导入订阅。

## 修改内容

- 移除 Feedback 页面入口，并禁用原有广告配置请求。
- 将 Clash 数据保存在程序目录的 `data`，Electron 用户数据保存在 `portable-user-data`。移动时请保留整个目录。
- 旧版配置迁移、系统代理、系统服务、驱动和开机启动设置不会随压缩包自动迁移。

Linux 的系统服务及系统网络设置仍由操作系统管理。请勿把包含个人订阅的实际使用目录公开分享。

## 校验 SHA-256

```text
5516e4bed51c784d0f4a6ee55dcf43f2738e52390b4df7a06acf074e68e4a377  Clash-0.20.39-portable-Windows-x64.7z
522b6cca367cc6683f69d31e9e4dfe5492058beb82186607dd63ed82f62628e3  Clash-0.20.39-portable-Linux-x64.tar.gz
```

本项目是历史版本的第三方重新打包；上游已停止维护。Windows 发布包尚未完成实际启动验证，Linux 修改版已在 Arch Linux 上启动并测试代理连接。


## Linux 多语言预览版

[下载中日英多语言预览版](https://github.com/qia7767/clash-for-windows-portable/releases/tag/v0.20.39-linux-multilingual-preview)。在窗口右下角切换 English、简体中文或日本語。常用菜单和设置已翻译，部分文字仍为英文；目前仅做语言切换自动测试，尚未完成完整桌面运行测试。

SHA-256: `86dc288658e047471f96ad07c23e782dd8838ee2deda658bc14d666f4b51525b`

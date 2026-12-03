# Clash 便携版与 Linux 网页管理器

本仓库整理了基于 Clash for Windows 0.20.39 发布包的两个非官方便携版，以及一个 Linux 网页管理器。Clash for Windows 修改版由发布包重新打包，并非原作者完整源码构建。

## 下载

从 [Releases](https://github.com/qia7767/clash-for-windows-portable/releases/tag/v0.20.39-portable) 选择：

- **Windows x64 便携版**：解压后运行 `Clash for Windows.exe`。
- **Linux x64 便携版**：解压后运行 `cfw`。
- **Linux 网页管理器**：解压后运行 `./start.sh`，需要 Node.js 20 或更高版本。

两个桌面便携版移除了 Feedback 入口并禁用广告配置请求，程序数据保存在同目录。Linux 网页管理器源码及操作说明位于 [web-manager](web-manager/README.md)。三个分发包均不包含个人订阅和配置。

## Linux 网页管理器

默认网页地址为 `http://Linux机器IP:8787`，默认管理密码是 **`123456`**。脚本支持通过 `CLASH_WEB_PASSWORD` 和 `CLASH_WEB_PORT` 修改密码和端口；密码设为空会关闭登录。默认密码公开且容易被猜到，HTTP 也不加密口令，请仅在可信网络使用，或使用 HTTPS 反向代理、VPN 或 SSH 隧道并限制访问。完整说明见 [web-manager/README.md](web-manager/README.md)。

## 说明

本仓库仅包含网页管理器的源代码；桌面便携版和 Clash 内核为历史二进制重新打包。系统代理、服务、驱动和开机启动设置不会随便携目录迁移。历史上游版本已停止维护。

Linux 桌面版曾在 Arch Linux 上启动并测试代理；Windows 桌面包尚未完成完整启动验证。Linux 网页管理器在 Arch Linux 上测试过内核、订阅、策略和代理。旧的 Linux 中日英界面预览版仍保留在历史预发布中。

## SHA-256

```text
5516e4bed51c784d0f4a6ee55dcf43f2738e52390b4df7a06acf074e68e4a377  Clash-0.20.39-portable-Windows-x64.7z
522b6cca367cc6683f69d31e9e4dfe5492058beb82186607dd63ed82f62628e3  Clash-0.20.39-portable-Linux-x64.tar.gz
5f9222015b82124bfb112d47bb696f920678c7958caec94d5f56f8e7f493dba6  clash-web-manager-linux.tar.gz
```

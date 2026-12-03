# Linux 网页管理器

Linux 上的 Clash 本地内核网页管理器。支持导入和更新 Clash YAML 订阅、配置切换、内核启停、选择节点与模式、测速、查看连接、规则分页及日志。默认管理端口为 `8787`，混合代理端口为 `7893`，内核控制接口仅绑定本机 `127.0.0.1:19090`。

## 使用 Release 压缩包

需要 Linux、Node.js 20 或更高版本。压缩包内含三种架构的历史 Clash 内核、GeoIP 数据和运行依赖；不包含个人订阅或配置，启动脚本内含公开默认密码。

```bash
tar -xzf clash-web-manager-linux.tar.gz
cd clash-web-manager-linux
./start.sh
```

打开 `http://Linux机器IP:8787`，默认密码为 **`123456`**。登录后导入订阅并启动内核。按 `Ctrl+C` 停止管理器及其启动的内核。配置保存在项目目录的 `runtime/`。

可以在运行时修改端口或密码：

```bash
CLASH_WEB_PORT=7892 CLASH_WEB_PASSWORD='自己的密码' ./start.sh
```

`CLASH_WEB_PASSWORD='' ./start.sh` 会关闭登录。默认密码公开且容易被猜到；网页使用 HTTP，口令和内容不加密。请仅在可信网络使用，或通过 HTTPS 反向代理、VPN、SSH 隧道保护，并限制防火墙访问。开放管理端口或关闭登录会允许网络中的其他用户操作 Clash。

## 源码运行

此目录提供管理器源码。源码仓库不包含 Clash 内核二进制文件或 GeoIP 数据库；请从本项目 Release 的 Linux 网页版压缩包获取，分别放在 `clash-for-linux/bin/` 和 `assets/Country.mmdb`。运行 `npm ci` 安装依赖后执行 `bash start.sh`。

## 已知限制

网页进程退出时会停止它启动的内核。系统代理、TUN、系统级服务和开机自启尚未整合；仅支持 Clash YAML 订阅，不支持通用订阅自动转换。服务端和历史内核为开发测试用途，并非原 Clash 项目完整源码。

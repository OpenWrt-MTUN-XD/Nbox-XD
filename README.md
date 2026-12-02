# Nbox-XD

> 基于 [MatsuriDayo/NekoBoxForAndroid](https://github.com/MatsuriDayo/NekoBoxForAndroid)（GPLv3）的长期维护分支，
> 与上游的差异见 [NOTICE](./NOTICE)。**单内核**：只使用 sing-box。

NekoBox for Android 的 Android 客户端，界面与上游一致，内核跟进上游稳定版。

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)
[![sing-box](https://img.shields.io/badge/sing--box-v1.14.7-blue)](https://github.com/SagerNet/sing-box)

## 与上游的差异

- 内核：由 `MatsuriDayo/sing-box` 1.12.19-neko-1 升级为 **上游 SagerNet/sing-box v1.14.7**，
  客户端侧改动以补丁形式公开在 [`patches/`](./patches)，构建时可复现
- 构建：CI 按固定 tag 克隆上游内核并打补丁，四架构 APK 自动构建
- 发版：打 `v*` tag 自动构建并发布 Release
- 包名保持 `moe.nb4a`，应用显示名为 `Nbox-XD`

## 安装

从 [Releases](https://github.com/OpenWrt-MTUN-XD/Nbox-XD/releases/latest) 下载对应架构的 APK：

- 绝大多数手机：`Nbox-XD-<版本>-arm64-v8a.apk`
- 老旧 32 位设备：`Nbox-XD-<版本>-armeabi-v7a.apk`
- 模拟器：`x86` / `x86_64`

> ⚠️ 签名说明：本项目的签名密钥与上游 NekoBox 官方版**不同**。若已安装官方版，需要先卸载
> （或换用不同包名的克隆）才能安装；卸载会清除应用内配置，请先导出配置备份。

## 签名与校验

发布包使用 Nbox-XD 自有密钥签名（`CN=Nbox-XD`），证书 SHA-256：

```
11:AA:B6:F7:D3:A8:2D:C8:85:59:E9:A4:8C:65:89:2D:23:BF:82:CE:AF:EB:71:7D:03:CC:6A:5B:94:F8:21:B8
```

校验方式：

```bash
apksigner verify --print-certs Nbox-XD-1.5.2-arm64-v8a.apk
keytool -printcert -jarfile Nbox-XD-1.5.2-arm64-v8a.apk
```

私钥不存放在仓库中，CI 通过仓库 Secret（`KEYSTORE_BASE64` / `KEYSTORE_PASS` / `ALIAS_NAME` / `ALIAS_PASS`）还原后签名。

## 构建

依赖：JDK 17、Android SDK（compileSdk 35）、NDK `25.0.8775105`、Go 1.25+。

```bash
# 目录结构要求：Nbox-XD 与 sing-box、libneko 同级
git clone https://github.com/OpenWrt-MTUN-XD/Nbox-XD
git clone --depth 1 --branch v1.14.7 https://github.com/SagerNet/sing-box
git clone https://github.com/MatsuriDayo/libneko && git -C libneko checkout 1c47a3af

git -C sing-box apply ../Nbox-XD/patches/sing-box-neko.patch
cd Nbox-XD && ./run lib core       # 生成 app/libs/libcore.aar
./gradlew app:assembleOssRelease   # 产物在 app/build/outputs/apk/oss/release/
```

或直接 `git push` 触发 GitHub Actions。

## 讨论

Telegram 群组：<https://t.me/+Kdxyw8yLTz85ODg5>

## License

GPL-3.0，上游版权归 NekoBox / sing-box 作者所有，详见 [LICENSE](./LICENSE) 与 [NOTICE](./NOTICE)。

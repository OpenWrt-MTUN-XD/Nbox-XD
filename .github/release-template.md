## Nbox-XD {{TAG}}

NekoBox for Android 的长期维护分支：界面沿用上游，内核跟随 sing-box 上游稳定版。

### 下载

| 架构 | 适用 |
| --- | --- |
| `Nbox-XD-{{VERSION}}-arm64-v8a.apk` | 绝大多数手机（推荐） |
| `Nbox-XD-{{VERSION}}-armeabi-v7a.apk` | 32 位老设备 |
| `Nbox-XD-{{VERSION}}-x86*.apk` | 模拟器 |

### 安装说明

- 应用显示名 `Nbox-XD`，包名 `moe.nb4a`
- 签名使用 Nbox-XD 自有密钥（`CN=Nbox-XD`），与 NekoBox 官方版**不同**。
  若已安装官方版，请先卸载再安装；卸载会清除应用数据，**请先在官方版中导出配置**。
- 证书 SHA-256：`11:AA:B6:F7:D3:A8:2D:C8:85:59:E9:A4:8C:65:89:2D:23:BF:82:CE:AF:EB:71:7D:03:CC:6A:5B:94:F8:21:B8`
- 校验签名：`apksigner verify --print-certs Nbox-XD-*.apk` 或
  `keytool -printcert -jarfile Nbox-XD-*.apk`

### 内核

sing-box **v1.14.7**（上游固定 tag），客户端所需改动以补丁形式公开于
[`patches/sing-box-neko.patch`](https://github.com/OpenWrt-MTUN-XD/Nbox-XD/blob/main/patches/sing-box-neko.patch)。

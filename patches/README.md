# patches

本目录存放 **Nbox-XD 对上游 sing-box 的改动**，CI 在克隆固定 tag 后应用。

| 文件 | 基线 | 说明 |
| --- | --- | --- |
| `sing-box-neko.patch` | `SagerNet/sing-box` **v1.14.7** | NekoBox 客户端所需的接口：`boxapi`（V2Ray 统计/控制 API）、`nekoutils`（geoip/geosite、selector 回调）、`dialer.DoNotSelectInterface`、VLESS mux flow 处理等 |

## 约定

1. 基线版本写死在 `buildScript/lib/core/get_source_env.sh` 的 `COMMIT_SING_BOX`。
2. 升级 sing-box 时只替换本目录补丁，构建脚本逻辑不变。
3. 补丁必须能用 `git apply --whitespace=nowarn` 干净应用到对应 tag。

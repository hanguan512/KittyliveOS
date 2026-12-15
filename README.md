# kittyliveOS

kittyliveOS 1.0，基于 **LineageOS 24.0**，目标设备为 **realme senna**。

这个仓库**不是完整的 LineageOS 源码树**，只包含设备树、源码修改补丁、同步清单和构建脚本。完整源码仍从 LineageOS 官方仓库同步，GApps 和厂商 blob 不随本仓库分发。

## 功能

- kittyliveOS 品牌化：Settings、SetupWizard、LineageParts、Recovery
- 设置 → 系统：kittyOS 1.0 信息卡片、logo、开发者和版本信息
- 开机动画、默认壁纸
- 设置 / 浏览器（Jelly）/ 相机（Aperture）定制图标
- FlClash 预装，但按**普通用户应用**安装：
  - 首次开机通过 `pm install` 安装到 `/data/app`
  - 可正常升级、卸载
  - 卸载后重启不会自动装回
  - 恢复出厂设置后会重新预装
- GApps（MindTheGapps）支持，首次开机不启动 Google SetupWizard
- 移除 Updater / 系统更新入口

## 目录结构

```text
KittyliveOS/
├── LICENSE
├── README.md
├── NOTICE
├── apply.sh
├── build.sh
├── local_manifests/
│   ├── senna.xml
│   └── gapps.xml
├── device/realme/senna/
└── patches/
```

## 准备源码

需要 Linux、`repo`、`git-lfs`，建议至少 300GB 磁盘和 32GB 内存（64GB 更稳）。

```bash
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
mkdir -p .repo/local_manifests
cp /path/to/KittyliveOS/local_manifests/*.xml .repo/local_manifests/
repo sync -c -j8 --force-sync --no-clone-bundle --no-tags
```

`senna.xml` 会同步设备树、kernel 和厂商 blob 仓库；`gapps.xml` 会同步 MindTheGapps 的 `vendor_gapps`。

## 应用修改

```bash
/path/to/KittyliveOS/apply.sh /path/to/lineage
```

脚本会：

1. 把 `device/realme/senna` 复制进源码树
2. 对修改过的项目执行 `git apply --binary`
3. 如存在 `.repo`，同步 local manifests 到 `.repo/local_manifests`

建议在 `repo sync` 之后、编译之前执行。

## 编译

```bash
cd /path/to/lineage
/path/to/KittyliveOS/build.sh
```

脚本会执行：

```bash
export RELEASE_TYPE=RELEASE
export BUILD_USERNAME=kittyliveos
export BUILD_HOSTNAME=kittyliveos
export BUILD_NUMBER=$(date -u +%Y%m%d)
source build/envsetup.sh
lunch lineage_senna-cp2a-user
export MALLOC_ARENA_MAX=2
export SOONG_NINJA=siso
m -j4 bootimage
m -j4 bacon
```

内存较紧的机器建议用 cgroup 限制，例如 64GB 主机：

```bash
systemd-run --scope \
  -p MemoryHigh=50G -p MemoryMax=54G -p MemorySwapMax=2G \
  /path/to/KittyliveOS/build.sh
```

输出：

```text
out/target/product/senna/kittyliveOS-24.0-YYYYMMDD-RELEASE-senna.zip
```

### Release 签名密钥

release 构建使用 `vendor/lineage-priv/keys` 下的签名密钥（由
`lineage/scripts/lineage-priv-template/keys.sh` 生成），构建时自动生效，
APK、APEX 和 OTA 包都会使用这套密钥签名，`ro.build.tags` 为 `release-keys`。

请妥善备份 `vendor/lineage-priv/keys`，不要提交到公开仓库（目录内含未加密私钥）。
如果设备之前刷的是 test-keys 构建，换用新密钥后不能直接增量 OTA 升级，
需要先清数据（或使用 LineageOS 的 key migration 脚本）再刷入新包。

## FlClash

- ROM 内文件：`/product/etc/flclash/FlClash.apk.bin`
- 首次开机服务：`/product/etc/init/init.flclash.rc`
- 安装脚本：`/product/etc/flclash/install_flclash.sh`
- 安装标记：`/data/local/tmp/flclash_preinstalled`

安装后的包路径为 `/data/app/...`，不是系统应用。普通重启不会重复安装；用户卸载后也不会自动装回；恢复出厂设置会清空标记，下次开机重新安装。

以后更新 ROM 内的 APK 时，如果希望已安装的用户强制更新，可以删除标记后重启：

```bash
adb shell rm /data/local/tmp/flclash_preinstalled
adb reboot
```

## 不包含的内容

- `vendor/gapps`（MindTheGapps，第三方版权）
- `vendor/realme/senna`、`vendor/oneplus/sm8450-common` 等厂商 blob
- kernel（由 `senna.xml` 指向上游仓库）
- `out/` 编译产物
- OTA zip（约 2.6GB）

OTA 不建议放进 git。GitHub Release 单个附件上限 2GB，2.6GB 的包需要拆分成分卷，或放到其他文件托管服务。

## 说明

本仓库的 ACDB 音频校准文件（`vendor/oneplus/sm8450-common` 下约 2.1MB）属于厂商 blob，未包含。缺少它们时不影响基本编译；如果需要完整音频校准，请从原厂固件提取并放到对应 vendor 仓库。

## 许可证与致谢

- 本仓库原创脚本/补丁：MIT，见 `LICENSE`
- LineageOS / AOSP：Apache-2.0
- realme senna / sm8450 设备树与 kernel：Apache-2.0 / GPL，见上游仓库
- MindTheGapps：不随仓库分发，见上游许可证
- FlClash：GPL-3.0，https://github.com/chen08209/FlClash
- 图标、开机动画、壁纸：由项目作者提供

完整第三方说明见 `NOTICE`。

开发者：瀚观、猫弦

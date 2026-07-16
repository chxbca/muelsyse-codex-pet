# Muelsyse Codex Pet / 缪尔赛思 Codex 宠物

一只可安装到 Codex Desktop 的非官方缪尔赛思自定义宠物，包含 9 组标准动作和 16 向注视动作。

An unofficial Muelsyse custom pet for Codex Desktop, with 9 standard animation sets and 16 gaze directions.

![Animation preview / 动作预览](./preview.png)

## 下载 / Download

从 [Releases](https://github.com/chxbca/muelsyse-codex-pet/releases/latest) 下载最新的 `muelsyse-codex-pet-*.zip`，然后完整解压。

Download the latest `muelsyse-codex-pet-*.zip` from [Releases](https://github.com/chxbca/muelsyse-codex-pet/releases/latest) and extract the whole archive.

## macOS 安装

1. 双击 `install-macos.command`。
2. 打开 Codex 设置中的 `Pets / 宠物`。
3. 进入 `Custom pets / 自定义宠物`，点击 `Refresh / 刷新`。
4. 选择“缪尔赛思”。

如果 macOS 阻止脚本运行，请右键脚本并选择“打开”，或使用下面的手动安装方式。

## Windows 安装

在解压目录打开 PowerShell，运行：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install-windows.ps1
```

随后打开 Codex 设置，进入 `Pets` → `Custom pets`，点击 `Refresh` 并选择“缪尔赛思”。

## Manual installation / 手动安装

Copy the entire `muelsyse` folder into the Codex `pets` directory:

- macOS: `~/.codex/pets/`
- Windows: `%USERPROFILE%\.codex\pets\`
- Custom `CODEX_HOME`: `$CODEX_HOME/pets/`

The files must be directly under the pet folder—do not add another nested `muelsyse` directory:

```text
.codex/pets/muelsyse/
├── pet.json
└── spritesheet.webp
```

Then open Codex Settings → `Pets` → `Custom pets`, select `Refresh`, and choose Muelsyse. If it does not appear, fully quit and reopen Codex. If the `Custom pets` section is missing, update Codex Desktop first.

## Uninstall / 卸载

Choose another pet in Codex, then remove the `.codex/pets/muelsyse` folder.

先在 Codex 中切换到其他宠物，再删除 `.codex/pets/muelsyse` 文件夹。

## Package contents / 包内文件

- `muelsyse/pet.json` — pet manifest / 宠物清单
- `muelsyse/spritesheet.webp` — v2 animation atlas / v2 动画图集
- `preview.png` — animation preview / 动作预览
- `install-macos.command` — macOS installer / macOS 安装脚本
- `install-windows.ps1` — Windows installer / Windows 安装脚本

## Disclaimer / 声明

This is an unofficial, non-commercial fan project and is not affiliated with or endorsed by Hypergryph, Arknights, PRTS, or OpenAI. Muelsyse, Arknights, and related character designs belong to their respective rights holders. See [NOTICE.md](./NOTICE.md) before redistributing the project.

这是非官方、非商业同人项目，与鹰角网络、《明日方舟》、PRTS 或 OpenAI 均无隶属或授权关系。缪尔赛思、《明日方舟》及相关角色设计的权利归各自权利方所有。再次分发前请阅读 [NOTICE.md](./NOTICE.md)。

Visual reference / 视觉参考：[PRTS 缪尔赛思页面](https://prts.wiki/w/%E7%BC%AA%E5%B0%94%E8%B5%9B%E6%80%9D)

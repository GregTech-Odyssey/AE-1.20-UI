# AE-1.20-UI · GTO 适配分支

[GregTech Odyssey（GTO）](https://gtodyssey.com) 整合包专用的 [AE-1.20-UI](https://github.com/GregTech-Odyssey/AE-1.20-UI) 材质包分支。

本分支以 [`master-1.20.1`](https://github.com/GregTech-Odyssey/AE-1.20-UI/tree/master-1.20.1) 为底包，针对 **Minecraft 1.20.1 + GregTech Odyssey ** 的模组环境补齐界面，提供亮色 `LightMode` 与暗色 `DarkMode` 两个版本。

当前适配版本：**GTO 0.6.0-dev34**。历史 `dev28` 改动与核对范围见 [dev28 适配说明](docs/zh-CN/GTO-dev28.md)。

`0.6.0-dev34` 修订全面适配已合入的 AE2 / ExtendedAE / GTOLib / GTOCore 1.21.1 新版界面（色板、升级栏底板、AE2WTLib 15.3.3 按钮底板、ExtendedAE 图标表、GTOCore 配方信息与统计图标、提示条与 EMI 配方暗色背景），并移除已由模组本体提供的 AE2 / ExtendedAE / AE2WTLib / AE2-Import-Export-Card 冗余资源（`LightMode` 本体界面直接复用模组内置的 1.21.1 亮色 UI，`DarkMode` 保留完整暗色 UI）。

`ui4` 修订同步最新 AE2 GTO 的终端设置行距，以及设施管理终端的工作状态、CPU 任务数量和 IO 无过滤图标，保留暗、亮主题配色。

`ui3` 修订为 EMI 配方侧边按钮补齐暗、亮主题配色，同时覆盖 GTM 的 `default` 与 `midnight` 配色方案。需要搭配包含 [GTM PR #82](https://github.com/GregTech-Odyssey/GregTech-Modern/pull/82) 的版本；旧版 GTM 不会读取新增的按钮颜色。

`ui2` 修订补齐神化强化、重铸、宝石切割、附魔库、分解界面及 BetterP2P 高级存储卡，覆盖消音模组的内置暗色选项，并改善暗色任务书状态文字的可读性。BetterP2P 暗色版保留浅色文字区域，以适配模组固定的深色字。

## 下载与安装

1. 在 Releases 页下载 `AE-Light-UI-*.zip` 或 `AE-Dark-UI-*.zip`；没有现成产物时也可以克隆本分支自行打包（见下一节）。
2. 把 zip 放进实例的 `minecraft/resourcepacks/` 目录。
3. 游戏内「选项 → 资源包」启用它，并移到列表最上方（否则会被其他资源包覆盖）。
4. 按 `F3 + T` 重载资源。

> 直接把 `LightMode/` 或 `DarkMode/` 文件夹放进 `resourcepacks/` 也可以，效果与 zip 相同。


## 注意事项

- 仅修改 UI 贴图与界面布局，不改变模组逻辑。
- 仅适用于 Minecraft 1.20.x。
- 与其他 AE 风格 UI 资源包互斥，请只启用其中一个。
- 本分支不含语言文件；如果界面文案异常，请检查模组或整合包自带的语言文件，而不是资源包。


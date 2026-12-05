<div align="center">

# FrameGuard 稳帧卫士 `v4.1.1 STABLE`

**Windows x64 原生单文件 PC 游戏 `1% Low / 0.1% Low` 稳帧与低延迟工具**

零 DLL 注入（100% 反作弊安全） · 首次修改自动快照一键无损还原 · 托盘极低后台（≈0% CPU） · 中英双语

[![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%2F%2011%20x64-blueviolet)]()
[![Runtime](https://img.shields.io/badge/Runtime-Native%20.NET%20WPF%20(~2MB)-0ea5e9)]()
[![License](https://img.shields.io/badge/License-MIT-10b981)]()

</div>

---

## ✨ 界面预览（v4.0 顶部 6 位 AI 娘动感导航栏）

彻底取消笨重侧边栏，**点顶部哪位角色头像，即切换她的专属主题色与功能面板**：

| 极琪猫 · 性能简介与三大场景 | 大肥鱼 · EZ 一键体检与游戏守护 |
| :---: | :---: |
| ![极琪猫性能简介](docs/screenshots/v4_01_jiqimao_home.png) | ![大肥鱼EZ模式](docs/screenshots/v4_02_deepseek_ez.png) |

| GPT白龙 · 6 开关零后台总控 & HUD | Claude · 28 项稳帧开关详解百科 |
| :---: | :---: |
| ![GPT白龙延迟总控](docs/screenshots/v4_03_gpt_monitor_lab.png) | ![Claude详情面板](docs/screenshots/v4_04_claude_details.png) |

| 豆包 · 基线快照与操作日志还原 | Grok · 网页直达、更新地址与配置 |
| :---: | :---: |
| ![豆包日志还原](docs/screenshots/v4_05_doubao_logs.png) | ![Grok更新配置](docs/screenshots/v4_06_grok_config.png) |

---

## 🚀 核心特性

### 1. 三大专属场景一键切换（打开首页直接点，不用懂底层参数）
- **★ 专注打游戏 · 电竞专用**：0.5ms 高精度时钟、Win11 全局时钟广播、备用内存自动清理、1:1 鼠标去加速、窗口化独立翻转优化、显卡 MSI 模式、大小核游戏走 P 核并压制闲杂后台。
- **▶ 边玩边看 · 视频画中画双全**：专治“边打游戏边开浏览器看视频/开直播画中画掉帧不满帧”！自动关闭 HAGS 与 DWM MPO，绝不压制浏览器，主动剥离 Chrome / Edge / B站等的 Win11 效率模式小绿叶限频，并在 Intel 混合架构 CPU 上实现**游戏走 P 大核、浏览器走 E 小核**各干各的。
- **● 主播推流 · 开直播专用**：关闭 HAGS 与 Windows Game DVR（防止偷占 NVENC 编码通道），解除网络多媒体限流、延长显卡 TDR 至 10s，并自动给 **OBS / B站直播姬 / 抖音直播伴侣 / 斗鱼 / 虎牙** 等推流软件提权并免疫小绿叶限频。
- **↺ 一键全部还原**：首次修改系统设置前自动捕获不可变基线快照，任何时候一键无损回滚。

### 2. 极低后台占用 · 所有检测均可一键开关
- 点顶部 **GPT白龙（延迟总控）** 即可在同一个总控台集中开关：**游戏内透明 HUD 悬浮窗**、**10 分钟定时巡检装置**、**零注入 DXGI ETW 抓帧与渲染延迟**、**鼠标 Raw Input 输入延迟**、**NVML 显卡传感器轮询**、**托盘极致低占用休眠模式**。
- 默认仅保留轻量巡检，关闭不需要的监控即彻底释放内核线程/钩子；缩到系统托盘且未开 HUD 时自动进入极低占用休眠（≈0% CPU）。

### 3. 100% 透明开源 · 零注入反作弊安全
- 不向任何游戏进程注入 DLL，不修改游戏文件；帧率与渲染队列采样与 PresentMon / CapFrameX 同源，采用 Windows 官方内核 ETW (`Microsoft-Windows-DXGI`)。
- 28 项优化均附带中英双语的「开启作用 / 关闭作用 / 底层原理 / 副作用 / 注册表或 API 精确路径」。

---

## 📦 下载与安装

前往本仓库右侧 **[Releases 页面](https://github.com/Muzi5/FrameGuard/releases/latest)** 下载最新版（仅 ~2 MB，纯原生单文件，无捆绑无广告）：

1. **推荐：`FrameGuard_Setup_v4.1.1.exe`** — 图形化一键安装向导（支持自选根目录、创建桌面/开始菜单快捷方式，并带干净卸载脚本）。
2. **绿色便携：`FrameGuard_v4.1.1_Portable.zip`** — 解压后直接双击 `FrameGuard.exe` 即可运行（图标与贴纸全内置）。

### 🔥 v4.1.1 STABLE 零跳动 0.5ms 独立时钟守护
- **根治 `15.625 ms ↔ 1.000 ms` 来回跳动**：首创单文件零 WPF 无窗口守护进程（`--timer-keeper`），彻底隔离 WPF 界面刷新触发 `timeBeginPeriod(1)/timeEndPeriod(1)` 冲掉 `NtSetTimerResolution(5000)` 的 Windows 内核冲突；实测 **0% 空闲 CPU、0 WPF/winmm 加载、父进程关闭或崩溃 15ms 自动释放零残留**，时钟稳稳钉死 **`0.500 ms`**。
- 修复首页关闭 NVML 轮询时误提示“需 NVIDIA 驱动”的文案，并在调度实测仪补充 Win11 全局时钟广播需重启生效的直白提示。

### 🔧 v4.1 STABLE 稳定性与低延迟深度修缮
- 修复 Win11 缩托盘后系统忽略 0.5ms 时钟锁定的坑（防休眠时钟常驻守护）。
- 彻底重构三大预设：保留 Win11 原生硬件直通（MPO）与平滑帧步调，去除易导致“画面发涩像电影”的激进项与跨模式残留脏状态。
- 备用内存自动清理升级为安全 90 秒冷却（仅纯空闲 ≤1.5GB 且备用 ≥3GB 时触发），杜绝洗掉游戏热贴图缓存。
- 游戏守护改为安全 `AboveNormal` 提权（绝不抢占 DWM/鼠标/音频线程）+ 后台异步线程扫描，鼠标回报率采样过滤停顿误报。

> **💡 首次运行安全提示（Windows SmartScreen 蓝框）**  
> 本软件为个人免费开源项目，未购买商业代码签名证书。首次下载双击 `.exe` 时 Windows 可能会提示“Windows 已保护你的电脑”，点击 **「更多信息」→「仍要运行」** 即可（也可随时审阅本仓库全部源码并自行编译）。

---

## 🛠️ 本地自行编译（无需安装 Visual Studio）

任意 Windows 10 / 11 电脑直接使用系统自带 `.NET Framework 4.x (csc.exe)` 即可一键构建：

```powershell
# 编译单文件主程序 -> dist\FrameGuard.exe
powershell -NoProfile -ExecutionPolicy Bypass -File build.ps1

# 打包发布（生成安装版 EXE + 绿色压缩包 -> release\）
powershell -NoProfile -ExecutionPolicy Bypass -File pack_release.ps1
```

---

## 🙏 声明与致谢
- 本工具所有系统优化均基于 Windows 官方公开 API 与标准注册表项，默认不关闭 Windows Defender，不破坏系统核心服务。
- 界面内部分二次元角色头像/Q版贴纸源自网络与 B 站二创交流分享，仅用于免费个人学习与界面展示，如有版权归属问题请联系删除或替换。

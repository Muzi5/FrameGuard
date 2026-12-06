<div align="center">

# FrameGuard 稳帧卫士 `v4.2 STABLE`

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

### 1. 三大专属场景一键切换 + 低延迟鼠标三挡随时切换
- **★ 专注电竞 · FPS + 看视频不卡**：0.500ms 独立零跳动时钟、Win11 全局时钟广播、保留硬件直通（MPO）与低延迟 HAGS，同时开启浏览器防小绿叶与大小核 E 核分流，打 FPS 顺带看视频也不卡！
- **▶ 网游多任务 · LOL / 魔兽**：专为 LOL、魔兽世界、魔兽争霸、FF14、DNF、剑网三等非 FPS 网游打造（内置 98+ 游戏库）！关闭 HAGS 保证高频切屏丝滑，不压制语音与浏览器，刷剧看攻略零掉帧。
- **● 开播平衡 · 游戏 & 直播双稳**：游戏与 OBS / B站直播姬 / 抖音直播伴侣同级 `AboveNormal` 双向平衡护航，关 HAGS 与系统录屏保 NVENC 编码不抢帧，弹幕浏览器走 E 核。
- **⚡ 低延迟鼠标三挡（低 · 原生舒适 / 中 · 竞技推荐 / 高 · 极限电竞）**：首页与托盘右键均可随时切换，覆盖 1:1 零加速、USB 防休眠、PCIe ASPM、HID 驱动队列（100/64/32）与 MMCSS 响应级别，全程快照可无损还原。
- **↺ 一键全部还原**：首次修改系统设置前自动捕获不可变基线快照，任何时候一键无损回滚。

### 2. 数据页面全开关化 · 极低后台占用
- 首页新增 **「首页实时数据仪表」开关**，可按需一键收起实时状态条与波形抽屉。
- 顶部 **GPT白龙（数据开关）** 升级为 8 开关数据总控台：集中自由开关 **HUD 悬浮窗**、**10 分钟定时巡检**、**DXGI 零注入抓帧**、**鼠标 Raw Input 输入延迟**、**NVML 显卡传感**、**托盘休眠**、**调度抖动实测仪**、**着色器缓存清理**；关掉的开关自动折叠卡片并彻底停止后台线程/磁盘扫描（≈0% CPU）。

### 3. 100% 透明开源 · 零注入反作弊安全
- 不向任何游戏进程注入 DLL，不修改游戏文件；帧率与渲染队列采样与 PresentMon / CapFrameX 同源，采用 Windows 官方内核 ETW (`Microsoft-Windows-DXGI`)。
- 28 项优化均附带中英双语的「开启作用 / 关闭作用 / 底层原理 / 副作用 / 注册表或 API 精确路径」。

---

## 📦 下载与安装

前往本仓库右侧 **[Releases 页面](https://github.com/Muzi5/FrameGuard/releases/latest)** 下载最新版（仅 ~2 MB，纯原生单文件，无捆绑无广告）：

1. **推荐：`FrameGuard_Setup_v4.2.exe`** — 图形化一键安装向导（支持自选根目录、创建桌面/开始菜单快捷方式，并带干净卸载脚本）。
2. **绿色便携：`FrameGuard_v4.2_Portable.zip`** — 解压后直接双击 `FrameGuard.exe` 即可运行（图标与贴纸全内置）。

### 🔥 v4.2 STABLE 场景重构 + 低延迟鼠标三挡 + 数据全开关
- **三大场景精准升级**：专注电竞支持顺滑看视频不卡（保留 MPO + 浏览器防小绿叶走 E 核）；网游多任务专调 LOL / 魔兽等非 FPS 网游（切屏丝滑、语音/刷剧零压制）；开播模式升级为游戏与直播双向平衡护航。
- **低延迟鼠标三挡（低 / 中 / 高）**：首页大卡与系统托盘右键均可随时切换（1:1 零加速 / USB 防休眠 / PCIe ASPM / 驱动队列 100·64·32 / MMCSS 响应），全程支持一键无损回滚。
- **数据页面全面开关化**：首页实时仪表与 GPT白龙 8 大监测/工具面板均支持玩家自由开关，关闭即收起卡片并彻底停用对应线程与磁盘扫描。

### 🔧 v4.1.1 STABLE 零跳动 0.5ms 独立时钟守护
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

<div align="center">

<img src="./assets/aki-emblem.svg" width="112" alt="AKI Media Center" />

# AKI Media Center（AKI 媒体中心）

**次世代高精度音频与视频重播架构**  
*Kaede Player 正统后继版本*

[English](../README.md) · [繁體中文](./README.zh-TW.md) · **简体中文** · [日本語](./README.ja.md)

[![Platform](https://img.shields.io/badge/Platform-Windows%20x64%20(AVX2)-0078D6?style=flat-square)](https://github.com/KaedeNKD/Aki_Media_Center/releases)
[![Release](https://img.shields.io/github/v/release/KaedeNKD/Aki_Media_Center?style=flat-square&color=38B2CE)](https://github.com/KaedeNKD/Aki_Media_Center/releases)
[![License](https://img.shields.io/badge/License-Proprietary%20%2F%20All%20Rights%20Reserved-EF4444?style=flat-square)](#法律与版权声明)

[官方门户](https://aki.kaedemeta.com) · [下载最新版本](https://github.com/KaedeNKD/Aki_Media_Center/releases) · [AKI Cloud](https://cloud.kaedemeta.com)

</div>

---

## 简介

**AKI Media Center** 是一款独立运行的闭源 Windows 桌面媒体中心，专为毫不妥协的数学运算精度、位完美（Bit-Perfect）硬件传输与流畅的光学毛玻璃美学而打造。

> **说明：** 本仓库仅作为 AKI Media Center 的官方二进制发行中心与版本归档库。源代码为专有资产，不对外公开托管。

## 核心特性

* **超高精度 DSP 管线** — 完整支持 64-bit / 106-bit / 212-bit 无误差代数音频处理、多相 FIR 重采样、辛几何连续统物理场（Symplectic Continuum Fields）、1-Bit Sigma-Delta（DSD）调制、纯线性人声救援 v3（Pure-Linear Vocal Rescue v3）与非线性 ZDF-TPT 参数均衡器。
* **位完美硬件传输** — 支持原生 ASIO、WASAPI 独占／共享模式、Native DSD / DoP，以及独立的虚拟 ASIO 影子管线（Virtual ASIO Shadow Pipeline）。
* **硬件加速视频与空间毛玻璃界面** — 基于 Qt6 RHI 的 D3D11VA 硬件直通视频映射、全屏剧院模式，以及封面自适应光学毛玻璃界面。
* **AKI Cloud 与在线一起听** — 同步听歌房间，支持零流量本地无损同步播放、自动 WebRTC P2P 无损 FLAC 串流与实时房间聊天室。
* **内置局域网 Web 遥控** — 针对移动端优化的局域网遥控网页，通过局域网内任意手机或电脑浏览器即可实时控制播放、歌词与队列。

## 系统需求

* **操作系统：** Windows 10 / Windows 11（64 位）
* **处理器：** 支持 **AVX2** 指令集的 x86-64 处理器
* **显卡：** 支持 Direct3D 11 的图形适配器

## 安装方式

1. 前往 [**Releases**](https://github.com/KaedeNKD/Aki_Media_Center/releases) 页面下载最新版 `.zip` 压缩包。
2. 解压至任意文件夹（绿色便携版，无需安装程序）。
3. 运行 `AKI Media Center.exe`。

> **SmartScreen 提示：** 本软件为独立发行的未签名便携版本，首次运行时 Windows SmartScreen 可能会弹出防护警告，请点击 **“更多信息 → 仍要运行”** 即可启动。

## 研究与学术文献

构成 AKI Media Center 核心的 106/212-bit 无误差代数 DSP 架构与实时非线性时频控制框架，已整理为两篇学术技术论文并正处于同行评审阶段。正式发表后将在此补充标准引用信息与 DOI 链接。

## 法律与版权声明

**免责声明：** AKI Cloud 仅提供实时信令与时间轴同步服务，不托管、存储或分发任何媒体文件。用户须自行确保对会话期间串流的本地音频拥有合法权利。

**Copyright © 2026 KaedeNKD. All rights reserved.**

AKI Media Center（包含其前身 Kaede Player）及其所有编译可执行文件、DSP 架构与资产均为专有软件，受 **《伯尔尼公约》** 及国际著作权法保护。未经明确书面授权，严禁任何形式的逆向工程、反编译、修改、镜像分发或商业再散布。

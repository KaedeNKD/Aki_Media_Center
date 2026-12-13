<div align="center">

<img src="./docs/assets/aki-emblem.svg" width="112" alt="AKI Media Center" />

# AKI Media Center

**Next-Generation High-Precision Audio & Video Reproduction Architecture**  
*Successor to Kaede Player*

**English** · [繁體中文](./docs/README.zh-TW.md) · [简体中文](./docs/README.zh-CN.md) · [日本語](./docs/README.ja.md)

[![Platform](https://img.shields.io/badge/Platform-Windows%20x64%20(AVX2)-0078D6?style=flat-square)](https://github.com/KaedeNKD/Aki_Media_Center/releases)
[![Release](https://img.shields.io/github/v/release/KaedeNKD/Aki_Media_Center?style=flat-square&color=38B2CE)](https://github.com/KaedeNKD/Aki_Media_Center/releases)
[![License](https://img.shields.io/badge/License-Proprietary%20%2F%20All%20Rights%20Reserved-EF4444?style=flat-square)](#legal--copyright)

[Official Portal](https://aki.kaedemeta.com) · [Download Latest Release](https://github.com/KaedeNKD/Aki_Media_Center/releases) · [AKI Cloud](https://cloud.kaedemeta.com)

</div>

---

## Overview

**AKI Media Center** is a standalone, closed-source Windows desktop media center engineered for uncompromising mathematical precision, bit-perfect hardware transport, and fluid optical glass aesthetics.

> **Note:** This repository serves exclusively as the official binary distribution hub and release archive for AKI Media Center. Source code is proprietary and not publicly hosted.

## Key Features

* **Ultra-High-Precision DSP Pipeline** — Full 64-bit / 106-bit / 212-bit error-free algebraic audio processing, polyphase FIR resampling, Symplectic Continuum Fields, 1-Bit Sigma-Delta (DSD) modulation, Pure-Linear Vocal Rescue v3, and nonlinear ZDF-TPT PEQ.
* **Bit-Perfect Hardware Transport** — Native ASIO, WASAPI Exclusive/Shared, Native DSD / DoP, and an isolated Virtual ASIO Shadow Pipeline.
* **Hardware-Accelerated Video & Spatial Glass UI** — D3D11VA direct video mapping, fullscreen Cinema Mode, and adaptive frosted-glass interface powered by Qt6 RHI.
* **AKI Cloud & Listen Together** — Synchronized listening rooms with zero-bandwidth local lossless playback, automatic WebRTC P2P lossless FLAC streaming, and live room chat.
* **Built-in LAN Web Remote** — Mobile-friendly web remote to control playback, lyrics, and queue from any phone or desktop browser on your local network.

## System Requirements

* **OS:** Windows 10 / Windows 11 (64-bit)
* **CPU:** x86-64 processor with **AVX2** instruction set support
* **GPU:** Direct3D 11 compatible graphics adapter

## Installation

1. Go to the [**Releases**](https://github.com/KaedeNKD/Aki_Media_Center/releases) page and download the latest `.zip` archive.
2. Extract the archive to any folder (portable, no installer required).
3. Run `AKI Media Center.exe`.

> **SmartScreen Notice:** As an independent, unsigned portable build, Windows SmartScreen may prompt a warning on first launch. Click **More info → Run anyway** to proceed.

## Research & Publications

The core 106/212-bit error-free algebraic DSP architectures and real-time nonlinear time-frequency control frameworks underlying AKI Media Center are documented in two technical manuscripts currently under peer review. Formal citations and DOI links will be added upon publication.

## Legal & Copyright

**Disclaimer**: AKI Cloud provides real-time signaling and synchronization only and does not host, store, or distribute any media files. Users are solely responsible for ensuring they hold the necessary rights to any local audio streamed during sessions.

**Copyright © 2026 KaedeNKD. All rights reserved.**

AKI Media Center (incorporating its predecessor, Kaede Player), including all compiled binaries, DSP architectures, and assets, is proprietary software protected under the **Berne Convention** and international copyright laws. Unauthorized reverse engineering, decompilation, modification, mirroring, or commercial redistribution is strictly prohibited without explicit written permission.

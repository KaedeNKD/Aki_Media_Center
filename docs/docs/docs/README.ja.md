<div align="center">

<img src="./assets/aki-emblem.svg" width="112" alt="AKI Media Center" />

# AKI Media Center（AKI メディアセンター）

**次世代高精度オーディオ＆ビデオ再生アーキテクチャ**  
*Kaede Player の後継バージョン*

[English](../README.md) · [繁體中文](./README.zh-TW.md) · [简体中文](./README.zh-CN.md) · **日本語**

[![Platform](https://img.shields.io/badge/Platform-Windows%20x64%20(AVX2)-0078D6?style=flat-square)](https://github.com/KaedeNKD/Aki_Media_Center/releases)
[![Release](https://img.shields.io/github/v/release/KaedeNKD/Aki_Media_Center?style=flat-square&color=38B2CE)](https://github.com/KaedeNKD/Aki_Media_Center/releases)
[![License](https://img.shields.io/badge/License-Proprietary%20%2F%20All%20Rights%20Reserved-EF4444?style=flat-square)](#法的事項と著作権)

[公式ポータル](https://aki.kaedemeta.com) · [最新版をダウンロード](https://github.com/KaedeNKD/Aki_Media_Center/releases) · [AKI Cloud](https://cloud.kaedemeta.com)

</div>

---

## 概要

**AKI Media Center** は、妥協のない数学的演算精度、ビットパーフェクトなハードウェア伝送、そして流麗な光学グラス UI を追求して設計された Windows 向けスタンドアロン・クローズドソースのメディアセンターです。

> **ご注意：** 本リポジトリは AKI Media Center の公式バイナリ配布およびリリースアーカイブ専用です。ソースコードはプロプライエタリ資産であり、一般公開されていません。

## 主な機能

* **超高精度 DSP パイプライン** — 64-bit / 106-bit / 212-bit 無誤差代数オーディオ処理、多相 FIR リサンプリング、シンプレクティック連続体場（Symplectic Continuum Fields）、1-Bit Sigma-Delta（DSD）変調、純線形ボーカルレスキュー v3（Pure-Linear Vocal Rescue v3）、および非線形 ZDF-TPT パラメトリック EQ を搭載。
* **ビットパーフェクト・ハードウェア伝送** — ネイティブ ASIO、WASAPI 排他／共有モード、Native DSD / DoP、および独立した仮想 ASIO シャドウパイプライン（Virtual ASIO Shadow Pipeline）に対応。
* **ハードウェア支援ビデオ＆空間グラス UI** — Qt6 RHI による D3D11VA ダイレクト映像マッピング、フルスクリーン・シアターモード、およびジャケット連動のアダプティブすりガラス UI。
* **AKI Cloud＆一緒に聴く** — ローカル音源によるゼロ帯域ロスレス同期再生、自動 WebRTC P2P ロスレス FLAC ストリーミング、リアルタイムチャットを備えたリスニングルーム。
* **内蔵 LAN Web リモート** — モバイル端末向けに最適化された Web リモコン。同一ローカルネットワーク内のスマートフォンや PC ブラウザから再生・歌詞・キューを即座に操作可能。

## 動作環境

* **OS:** Windows 10 / Windows 11（64-bit）
* **CPU:** **AVX2** 命令セットに対応した x86-64 プロセッサ
* **GPU:** Direct3D 11 対応グラフィックスアダプター

## インストール方法

1. [**Releases**](https://github.com/KaedeNKD/Aki_Media_Center/releases) ページから最新の `.zip` アーカイブをダウンロードします。
2. 任意のフォルダーに展開します（インストール不要のポータブル版）。
3. `AKI Media Center.exe` を実行します。

> **SmartScreen について：** 個人開発の未署名ポータブル版のため、初回起動時に Windows SmartScreen の警告が表示される場合があります。**「詳細情報 → 実行」** をクリックして起動してください。

## 研究と学術論文

AKI Media Center の中核をなす 106/212-bit 無誤差代数 DSP アーキテクチャおよびリアルタイム非線形時間周波数制御フレームワークについては、現在査読中の 2 本の技術論文にまとめられています。正式な引用情報および DOI リンクは公開後に追記されます。

## 法的事項と著作権

**免責事項：** AKI Cloud はリアルタイムのシグナリングおよび同期のみを提供し、メディアファイルのホスティング・保存・配信は行いません。セッション中に配信するローカル音声の権利はユーザー自身の責任において確保してください。

**Copyright © 2026 KaedeNKD. All rights reserved.**

AKI Media Center（前身の Kaede Player を含む）およびすべてのコンパイル済みバイナリ、DSP アーキテクチャ、アセットは **ベルヌ条約** および国際著作権法により保護されるプロプライエタリソフトウェアです。事前の明示的な書面による許可なく、リバースエンジニアリング、逆コンパイル、改変、ミラーリング、または商業的再配布を行うことは固く禁じられています。

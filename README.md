# blood-bgm

番号とスタイルを渡すと、ループするBGMを1曲作ってWAVに書き出すコマンドです。作曲も音作りも [Blood](https://github.com/anomalyco/blood) で書いています。

```
out/bgm 7 out/rock7.wav rock
```

同じ番号とスタイルなら、必ず同じ曲になります。番号を変えると別の曲になります。

## スタイル

| 名前 | 中身 | 試聴 |
|---|---|---|
| `future`（省略時） | 切ないフューチャーベース | [future.mp3](samples/future.mp3) |
| `rock` | ギター中心の疾走ロック | [rock.mp3](samples/rock.mp3) |
| `battle` | 弦、戦太鼓、重いギターの戦闘曲 | [battle.mp3](samples/battle.mp3) |
| `kawaii` | 高速四つ打ち、チップ音、刻んだ声 | [kawaii.mp3](samples/kawaii.mp3) |
| `drama` | ピアノと弦が主役、後半ほど厚くなる | [drama.mp3](samples/drama.mp3) |

試聴用のファイルは、どれも番号1の曲です。`future` は約53秒、ほかは約80〜95秒です。終わりの余韻が頭につながるので、そのままループできます。

## ダウンロード（Windows）

[Releases](https://github.com/Kon20040818/blood-bgm/releases/latest) のzipを展開し、そのフォルダで実行します。ビルドは不要です。

```
bgm.exe 7 rock7.wav rock
```

署名がないため、Windowsの警告が出ることがあります。`VCRUNTIME140.dll` がないと出たら、[Visual C++ 再頒布可能パッケージ](https://aka.ms/vs/17/release/vc_redist.x64.exe)を入れてください。

## ビルド

Blood 0.0.30 と Clang が必要です。Bloodはまだ開発中の言語なので、ほかの版では動かないことがあります。

Linux / macOS:

```sh
curl -fsSL https://blood-lang.org/install.sh | sh -s -- --version 0.0.30
export PATH="$HOME/.blood/bin:$PATH"
mkdir -p out && blood build bgm.main -o out/bgm
```

Windows では、[BloodのWindows向け手順](https://github.com/anomalyco/blood/blob/v0.0.30/docs/windows-bootstrap.md)で `blood` と LLVM を入れてから `build.cmd` を実行します。できるのは `out\bgm.exe` です。

`rock` `battle` `drama` は `assets/guitar.wav` を読むので、このフォルダの中で実行してください。テストは `blood test` で動きます。

動作を確かめているのは Windows 11 と、CIの Ubuntu 24.04 です。macOS では試していません。

## しくみ

コード進行、メロディー、曲の構成を番号から決め、楽器の音を計算して混ぜます。メロディーは、拍の強い所や長い音が必ず和音の音になるように作ります。AIモデルは使いません。

| ファイル | 役割 |
|---|---|
| `src/theory.blood` | 和音の読み取り、音階、メロディー、ソロ（`future` 以外） |
| `src/band.blood` | `future` 以外の構成、コード進行、リズムの型 |
| `src/song.blood` | `future` の作曲 |
| `src/render.blood` | `future` の構成と、全スタイル共通の仕上げ |
| `src/guitar.blood` | 録音したギターの演奏、アンプ、スピーカー |
| `src/guitar_table.blood` | 録音の位置と音程の表 |
| `src/drumkit.blood` | ドラムと部屋の響き |
| `src/keys.blood` | ピアノ音の使い回し |
| `src/amp.blood` | うなるベース、チップ音 |
| `src/inst.blood`, `src/dsp.blood` | そのほかの楽器と効果 |

## ライセンス

コードは [MIT](LICENSE) です。

`assets/guitar.wav` は、FreePats の [Electric Guitar FSBS (direct)](https://github.com/freepats/electric-guitar-FSBS-direct)（CC0 1.0）を1本にまとめ、音量をそろえたものです。録音を使っているのはギターだけです。

作った曲は自由に使えます。

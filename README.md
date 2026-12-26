# 纯白紧凑

搜狗输入法 Mac 版的单行候选皮肤。纯白圆角背景、细灰边框、黑灰文字，保留翻页箭头，候选条不显示品牌标志。

[下载皮肤和源码](https://github.com/baibinggyu/sogou-mac-pure-white/archive/refs/heads/main.zip)

## 使用

1. 解压后找到 `纯白紧凑` 文件夹。请保留其中的 `skin.ini` 和全部 PNG。
2. 这是本地皮肤目录备份，ZIP 不能双击安装。若曾在本机启用此皮肤，退出搜狗后将文件夹放回原来的用户皮肤目录。覆盖前请备份旧文件。
3. 在搜狗「个性装扮 → 外观设置」中选择横排、单行、12 pt、5 个候选，关闭卷轴模式。

本机测试使用的目录为 `~/Library/Application Support/Sogou/InputMethod/SogouPY.users/00000001/Skins/`。账号目录和皮肤加载方式可能随版本而变。首次使用需要让搜狗的用户配置 UserPreferences.plist 中的 keySkinPath 指向该皮肤文件夹的绝对路径。修改前请备份配置。从加密皮肤切换时，旧的 keySkinEncryptMD5 可能需要移除。

## 修改背景

在装有 Xcode 命令行工具的 Mac 上，从仓库根目录运行以下命令，重新绘制普通和 Retina 两种背景。

```sh
cd 纯白紧凑
clang -framework Cocoa ../源码/white.m -o ./sg-white-render
./sg-white-render
```

修改候选字颜色和边距时请保留 skin.ini 的 UTF-16 LE 编码和 BOM。错误的编码可能导致输入法无法启动。

## 来源

基于搜狗输入法 Mac 版内置「简约白」配置调整，翻页箭头沿用该皮肤的素材。白色背景使用 Objective-C 和 AppKit 绘制。非搜狗官方项目。

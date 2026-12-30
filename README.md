# Aminoac-Rime (阿米诺斯语输入法)

基于 Rime 的阿米诺斯语专用输入方案（作者：**Clmatt**）

## 特色
- **从右向左书写手感**：新字母自动推挤旧字母向右，模拟 RTL 书写体验
- **自动反转逻辑**：输入拼音，自动输出对应的阿米诺斯语单词
- **中文辅助提示**：候选框保留中文含义，方便拼写确认
- **自定义国旗字体**：输入 `amflag` / `amgq` / `guoqi` 等触发词可显示彩色阿米诺斯国旗（`aminosi_flags.ttf`）
- **v1.3.0 常用布局与工具栏（Trime）**：
  - 常驻工具栏（左 → 右）：更多工具、emoji、切换键盘、粘贴板、繁/简（纯文字，自动跟随配色）、编辑、收起键盘
  - 4 行 26 键主布局：大写字母显示、长按角标符号、长按 `中/英` 切换系统输入法/语言、长按空格跳转语音输入法（保留 `阿米诺斯` 标签）
  - 新增**大千式注音键盘**（`bopomofo`），可在工具栏「切换键盘」一键在拼音 / 注音 / 数字 / 符号之间切换
  - 新增 **编辑键盘**（全选、方向键、选择、复制、剪切、粘贴、行首/行尾、撤销/重做）与 **liquid_keyboard**（emoji、常用、中文/英文标点、颜文字、全 emoji）
  - 内置 5 套配色：`Default`（深灰常用布局）、`谷歌／Google`、`谷歌深色／Google Dark`、`Google+`、`Dark`（已移除 `Steam`）

## 版本与安装包

| 安装包 | 适用方案 | 说明 |
|---|---|---|
| `aminoac.trime.v1.3.0.zip` | 朙月拼音（`luna_pinyin`）+ 注音 | 安卓 **Trime v3.3.9+**（内置 librime 1.16.1+），繁简开关统一为 `simplification` |
| `aminoac.cang.ice.v1.3.0.zip` | 雾凇拼音（`rime_ice`）+ 注音 | 安卓 **Trime v3.3.9+** + 雾凇拼音，适配 `traditionalization`；iOS 仓输入法仅使用其中的 `rime_ice.custom.yaml`、`rime.lua`、`aminosi_flags.ttf` |

> [!WARNING]
> 安装包内的 `bopomofo.schema.yaml` 来自 `rime-bopomofo` master，要求 **librime ≥ 1.16**（Trime v3.3.9 已满足）。请勿直接解压到旧版小狼毫（如 librime 1.13.1）的用户目录，否则部署会报错。

## 安装说明（安卓系统 / Trime v3.3.9+）

1. **安装内核**：下载并安装 [Trime 同文输入法](https://github.com/osfans/trime/releases)（v3.3.9 或更新）
2. **下载配置**：在本项目 [Releases](https://github.com/CL-matt/aminaoc.trime/releases) 下载对应版本：
   - 朙月拼音用户：`aminoac.trime.v1.3.0.zip`
   - 雾凇拼音用户：`aminoac.cang.ice.v1.3.0.zip`（需先自行安装 `rime-ice` 方案）
3. **部署文件**：
   - 将压缩包内文件解压到手机存储目录：`/storage/emulated/0/rime`（或 `/sdcard/rime`）：
     - 主题与方案：`ami.trime.yaml`、`rime.lua`、`luna_pinyin.custom.yaml`（或 `rime_ice.custom.yaml`）
     - 注音支持：`bopomofo.schema.yaml`、`bopomofo.custom.yaml`、`zhuyin.yaml`、`terra_pinyin.dict.yaml`
     - 可选参考：`MERGE_default.custom.yaml`（同文不会自动读取，保留或忽略均可）
   - 将 `aminosi_flags.ttf` 复制到 `rime/fonts/aminosi_flags.ttf`
   - 如图 ![Screenshot_20260321_193153_com_hihonor_filemanager_StorageActivity](https://github.com/user-attachments/assets/d345fc89-a320-464e-8c58-e29ee85d6205)
4. **重新部署并添加方案**：
   - 打开同文输入法，点击 **“部署”**（首次编译 `terra_pinyin.dict.yaml` 需几秒）
   - 进入同文 **「方案列表」**，直接添加 **注音**（并确认 **aminoac** / 雾凇拼音已在列表中），返回后同文会自动写入 `default.custom.yaml` 并重新部署（无需在手机上手动编辑 `.yaml`）
   - 若偏好在电脑上手动合并方案列表，可参考包内的 `MERGE_default.custom.yaml`（安装包不包含 `default.custom.yaml`，不会覆盖原有方案）
5. **激活与使用**：
   - 在键盘样式中切换主题 **`Aminoac`**，在配色中选择 **`Default`** 或任意谷歌配色（`谷歌／Google`、`谷歌深色／Google Dark`、`Google+`、`Dark`）
   - 输入 `amflag` 或 `guoqi` 即可在候选栏看到彩色阿米诺斯国旗

> **雾凇拼音版提示**：雾凇词库为简体字源（`traditionalization` 转繁），注音的 `terra_pinyin` 为繁体字源（`t2s.json` 转简），开关方向相反。在 `rime_ice` 下工具栏「简/繁」按钮正常联动；切到注音后，请点击工具栏最左侧 **⊞ 更多工具** 切换注音原生的繁/简/港/台开关。

## 安装说明（iOS 系统 / 仓输入法 cang）

1. **安装内核**：
   - [官方文档](https://ihsiao.com/apps/hamster/docs/guides/file_manager/)
   - [参考文档1](https://blog.fernvenue.com/zh/archives/configure-hamster-and-rime-on-ios/)
2. **下载配置**：在本项目 [Releases](https://github.com/CL-matt/aminaoc.trime/releases) 下载 `aminoac.cang.ice.v1.3.0.zip`（或旧版 `aminoac.cang.ice.v1.2.1.zip`），iOS 仓输入法只需导入其中的 `rime_ice.custom.yaml`、`rime.lua` 与字体 `aminosi_flags.ttf`；`ami.trime.yaml` 仅供安卓 Trime 使用。

## v1.3.0 更新日志

完整设计与 Trime v3.3.9 源码核验记录见 [v1.3.0-keyboard-redesign.md](v1.3.0-keyboard-redesign.md)。

- 新增顶部常驻工具栏：`⊞ 更多工具`、`☺ emoji`、`⌨ 切换键盘`、`✂ 粘贴板`、`繁/简`（纯文字，自动适配配色）、`‹I› 编辑`、`⌄ 收起`
- 重写 26 键主布局对齐常用深灰风格，长按 `中/英` 弹出系统输入法/语言选择，长按空格跳转语音输入法
- 新增 `bopomofo` 大千注音键盘、`keyboard_picker` 切换面板、`editor` 编辑键盘及 `liquid_keyboard` 表情/符号面板
- 修复 `阿米诺斯语` / `default` 别名缺少 `ascii_mode: 0` 的导入警告，`number` / `symbols` 空格键由 `⎵` 改为 `空格`
- 移除 `steam` 配色，新增 `google`、`google_dark`、`google_plus` 三套谷歌配色
- 将主题、`liquid_keyboard` 及全部 6 个键盘的作者字段更新为 `Clmatt`
- 同步提供雾凇拼音适配包 `aminoac.cang.ice.v1.3.0.zip`（适配 `traditionalization` 与 `rime_ice` 切换）
- 已在 [trime-web](https://trime-web.outerstudio.com/tool/) 完成预览与校验：**0 报错、0 警告**（注：`trime-web` 不支持 `liquid_keyboard` 且不加载本地主题资源，请勿直接用其导出文件覆盖本地 `ami.trime.yaml`）

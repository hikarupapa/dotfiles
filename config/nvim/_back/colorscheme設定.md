# neovim設定時に安全にカラースキームを適用する。lua

```lua
vim.cmd [[
try
  colorscheme nightfox
catch /^Vim\%((\a\+)\)\=:E185/
  colorscheme default
  set background=dark
endtry
]]
```
1. `try ... endtry`:  
内部の処理でエラーが起きても、Vim全体の起動が中断されないようにする例外処理のブロックです。
1. `colorscheme nightfox`:  
nightfox（人気のVim/Neovim用テーマ）を適用しようと試みます。
1. `catch /^Vim\%((\a\+)\)\=:E185/`:  
Nightfoxのプラグインがまだインストールされていない等で、カラースキームが存在しないエラー（E185: Cannot find color scheme ...）が発生したときだけ処理を横取り（キャッチ）します。
1. `colorscheme default` ＆ `set background=dark`:  
Nightfoxが見つからなかった場合に、標準のデフォルト配色にフォールバック（安全に切り替え）し、背景を黒系に指定します。

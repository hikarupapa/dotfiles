 vim.fn['skkeleton#config']({
  globalDictionaries = {
    { "/usr/share/skk/SKK-JISYO.L", "euc-jp" },
    { "/usr/share/skk/SKK-JISYO.geo", "euc-jp" },
    { "/usr/share/skk/SKK-JISYO.jinmei", "euc-jp" },
    { "/usr/share/skk/SKK-JISYO.law", "euc-jp" }
  },
  eggLikeNewline = true,
  keepState = true,
  showCandidatesCount = 2,
  registerConvertResult = true,
 })
 vim.fn['skkeleton#register_keymap']('input', '/', 'abbrev')

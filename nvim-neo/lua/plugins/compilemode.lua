vim.pack.add({
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  -- if you want ANSI escape code support:
  -- { src = "https://github.com/m00qek/baleia.nvim", version = "v1.3.0" },
  { src = "https://github.com/ej-shafran/compile-mode.nvim", version = vim.version.range("^5.0.0") },
  -- or pin to the latest tag:
  -- { src = "https://github.com/ej-shafran/compile-mode.nvim", version = "v5.0.0" },
})

---@type CompileModeOpts
vim.g.compile_mode = {
  -- if you use something like `nvim-cmp` or `blink.cmp` for completion,
  -- set this to fix tab completion in command mode:
  input_word_completion = true,
  -- to add ANSI escape code support, add:
 -- baleia_setup = true,
  -- to make `:Compile` replace special characters (e.g. `%`) in
  -- the command (and behave more like `:!`), add:
  -- bang_expansion = true,
}

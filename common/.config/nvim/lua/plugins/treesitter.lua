local ensureInstalled = {
  "bash",
  "git_config",
  "git_rebase",
  "json",
  "lua",
  "markdown",
  "markdown_inline",
  "python",
  "regex",
  "ssh_config",
  "toml",
  "vim",
  "vimdoc",
  "xml",
  "yaml",
  "zsh",
}
local alreadyInstalled = require("nvim-treesitter.config").get_installed()
require("nvim-treesitter").install(vim
  .iter(ensureInstalled)
  :filter(function(parser)
    return not vim.tbl_contains(alreadyInstalled, parser)
  end)
  :totable())

vim.api.nvim_create_user_command("TSUpdateSync", function()
  require("nvim-treesitter.install").update(nil, { summary = true }):wait()
end, { desc = "Blocking version of `:TSUpdate`." })

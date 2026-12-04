return {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
  ---lspconfig's default skips repos without an oxfmt config, so oxfmt never attached there
  ---@param bufnr integer
  ---@param on_dir fun(root_dir?: string)
  root_dir = function(bufnr, on_dir)
    on_dir(
      vim.fs.root(bufnr, { { ".oxfmtrc.json", ".oxfmtrc.jsonc", "oxfmt.config.ts" }, ".git" })
        or vim.fn.getcwd()
    )
  end,
  workspace_required = false,
}

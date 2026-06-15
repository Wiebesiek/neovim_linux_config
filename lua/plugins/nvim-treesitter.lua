return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile" },
  cmd = { "TSInstall", "TSUpdate", "TSUpdateSync" },
  config = function()
    local ensure_installed = {
      "c_sharp", "lua", "luap", "vim", "vimdoc", "javascript", "typescript",
      "html", "css", "json", "yaml", "markdown", "markdown_inline"
    }

    -- Install missing parsers
    require("nvim-treesitter").install(ensure_installed)

    -- Enable treesitter-based highlighting and indentation for supported filetypes
    vim.api.nvim_create_autocmd("FileType", {
      callback = function()
        local ok = pcall(vim.treesitter.start)
        if not ok then return end
      end,
    })
  end,
}

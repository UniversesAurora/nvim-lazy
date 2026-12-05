return {
  -- Use clice instead of clangd for C/C++ analysis
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = { enabled = false },
        clice = {},
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      if not vim.tbl_contains(opts.ensure_installed, "clice") then
        table.insert(opts.ensure_installed, "clice")
      end
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "c", "cpp" })
    end,
  },
}

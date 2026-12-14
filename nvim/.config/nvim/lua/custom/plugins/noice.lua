return {
  {
    'folke/noice.nvim',
    event = 'VeryLazy',
    dependencies = { 'MunifTanjim/nui.nvim' },
    opts = {
      cmdline = { enabled = true, view = 'cmdline_popup' },
      messages = { enabled = false },
      notify = { enabled = false },
      lsp = { progress = { enabled = false } },
      views = {
        cmdline_popup = {
          relative = 'cursor',
          position = { row = 1, col = 0 },
          size = { width = 50, height = 'auto' },
        },
      },
    },
  },
}

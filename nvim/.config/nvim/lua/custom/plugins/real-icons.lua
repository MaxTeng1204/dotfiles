---@module 'lazy'
---@type LazySpec
return {
  'Mirsmog/real-icons.nvim',
  lazy = false,
  build = ':RealIcons install',
  opts = {
    integrations = {
      neo_tree = true,
      snacks_picker = true,
      telescope = true,
      lualine = true,
    },
  },
}

-- Show dotfiles everywhere. neo-tree hides them by default, and AstroNvim's
-- <Leader>ff only includes them when cwd is a git repo. .gitignored files stay
-- hidden in both (<Leader>fF still finds everything, ignored files included).

---@type LazySpec
return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      filesystem = {
        filtered_items = {
          hide_dotfiles = false,
          never_show = { ".git", ".DS_Store" },
        },
      },
    },
  },
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      mappings = {
        n = {
          ["<Leader>ff"] = {
            function() require("snacks").picker.files { hidden = true } end,
            desc = "Find files",
          },
        },
      },
    },
  },
}

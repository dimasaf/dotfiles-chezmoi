return {
  -- Smooth (animated) scrolling off; LazyVim enables it in its snacks opts.
  { "folke/snacks.nvim", opts = { scroll = { enabled = false } } },

  -- Tab bar matching sainnhe's lightline tabline: "N <thin-sep> name", no icons or close
  -- buttons, green logo block at the left, git branch block at the right.
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        -- stylua: ignore
        numbers = function(opts) return opts.ordinal .. " " .. vim.fn.nr2char(0xE0BB) .. " " end,
        show_buffer_icons = false,
        show_buffer_close_icons = false,
        show_close_icon = false,
        indicator = { style = "none" },
        -- stylua: ignore
        separator_style = { vim.fn.nr2char(0xE0BC), vim.fn.nr2char(0xE0BA) },
        custom_areas = {
          left = function()
            return { { text = " " .. vim.fn.nr2char(0xE62B) .. " ", fg = "#1e2326", bg = "#a7c080", gui = "bold" } }
          end,
          right = function()
            local head = vim.b.gitsigns_head
            local name = (head ~= nil and head ~= "") and head or vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
            return {
              {
                text = " " .. vim.fn.nr2char(0xE0A0) .. " " .. name .. " ",
                fg = "#1e2326",
                bg = "#a7c080",
                gui = "bold",
              },
            }
          end,
        },
      },
      -- everforest dark hard palette; names on the left are bufferline groups
      highlights = {
        fill = { bg = "#1e2326" },
        background = { fg = "#859289", bg = "#272e33" },
        buffer_visible = { fg = "#9da9a0", bg = "#272e33" },
        buffer_selected = { fg = "#d3c6aa", bg = "#2e383c", bold = true, italic = false },
        numbers = { fg = "#7a8478", bg = "#272e33" },
        numbers_visible = { fg = "#859289", bg = "#272e33" },
        numbers_selected = { fg = "#a7c080", bg = "#2e383c", bold = true },
        separator = { fg = "#1e2326", bg = "#1e2326" },
        separator_visible = { fg = "#1e2326", bg = "#272e33" },
        separator_selected = { fg = "#1e2326", bg = "#2e383c" },
        close_button = { fg = "#7a8478", bg = "#272e33" },
        close_button_visible = { fg = "#859289", bg = "#272e33" },
        close_button_selected = { fg = "#e67e80", bg = "#2e383c" },
        modified = { fg = "#dbbc7f", bg = "#272e33" },
        modified_visible = { fg = "#dbbc7f", bg = "#272e33" },
        modified_selected = { fg = "#dbbc7f", bg = "#2e383c" },
        duplicate = { fg = "#dbbc7f", bg = "#272e33", italic = true },
        duplicate_selected = { fg = "#dbbc7f", bg = "#2e383c", italic = true },
        indicator_selected = { fg = "#a7c080", bg = "#2e383c" },
        trunc_marker = { fg = "#7a8478", bg = "#1e2326" },
        offset_separator = { fg = "#1e2326", bg = "#1e2326" },
        error = { fg = "#e67e80", bg = "#272e33" },
        error_selected = { fg = "#e67e80", bg = "#2e383c" },
        error_diagnostic = { fg = "#e67e80", bg = "#272e33" },
        error_diagnostic_selected = { fg = "#e67e80", bg = "#2e383c" },
        warning = { fg = "#dbbc7f", bg = "#272e33" },
        warning_selected = { fg = "#dbbc7f", bg = "#2e383c" },
        warning_diagnostic = { fg = "#dbbc7f", bg = "#272e33" },
        warning_diagnostic_selected = { fg = "#dbbc7f", bg = "#2e383c" },
        info = { fg = "#7fbbb3", bg = "#272e33" },
        info_selected = { fg = "#7fbbb3", bg = "#2e383c" },
        info_diagnostic = { fg = "#7fbbb3", bg = "#272e33" },
        info_diagnostic_selected = { fg = "#7fbbb3", bg = "#2e383c" },
        hint = { fg = "#83c092", bg = "#272e33" },
        hint_selected = { fg = "#83c092", bg = "#2e383c" },
        hint_diagnostic = { fg = "#83c092", bg = "#272e33" },
        hint_diagnostic_selected = { fg = "#83c092", bg = "#2e383c" },
      },
    },
  },

  {
    "sainnhe/everforest",
    lazy = false,
    priority = 1000,
    -- init() runs before any colorscheme is applied, so these g: vars are always in place
    init = function()
      vim.g.everforest_background = "hard" -- hard | medium | soft; ghostty theme is hard
      vim.g.everforest_enable_italic = 1
      vim.g.everforest_disable_italic_comment = 1
      vim.g.everforest_transparent_background = 1 -- 0 = solid bg0, 1 = Normal is NONE (shows terminal bg), 2 = fully transparent
      vim.g.everforest_better_performance = 1
    end,
  },

  -- LazyVim loads tokyonight by default; point it at everforest instead.
  { "LazyVim/LazyVim", opts = { colorscheme = "everforest" } },
}

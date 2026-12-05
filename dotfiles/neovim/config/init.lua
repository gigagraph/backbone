-- Vanilla nvim config

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.timeoutlen = 1000

-- Since space is mapped to be the leader key, prevent it from performing any other operations
vim.keymap.set("n", "<Space>", "<nop>", { noremap = true, silent = true })
vim.keymap.set("v", "<Space>", "<nop>", { noremap = true, silent = true })

vim.opt.mouse = "nvi"

vim.opt.wrap = true

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.scrolloff = 5

vim.opt.shiftwidth = 2
vim.opt.autoindent = true
-- Have fine-grained control over spaces in normal mode. Prioritize simpler
-- control over code structure in insert.
vim.opt.smarttab = true
-- Indent with spaces by default. CTRL-V<Tab> to force insert tab when this is
-- on. Can ba overridden for specific fyletypes, if the language requres tabs
-- for indentations.
vim.opt.expandtab = true

-- TODO: set this per filetype
vim.opt.textwidth = 0
vim.opt.colorcolumn = { 80, 120 }

vim.opt.fixendofline = true

vim.opt.termguicolors = true

-- TODO: enable spell opt and set locales/spelllang: https://neovim.io/doc/user/spell.html

-- Set options per filetype
-- TODO: move this to a separate file/organize with filetype plugins
vim.api.nvim_create_autocmd("FileType", {
  desc = "Set backbone configs for 'python' filetype",
  group = vim.api.nvim_create_augroup("bkb-ft-configs-python", { clear = true }),
  pattern = "python",
  callback = function(ev)
    vim.opt_local.expandtab = true
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.shiftwidth = 2
  end,
})

-- Basic keybindings
vim.keymap.set(
  { "n", "v" },
  "<leader><leader>n",
  vim.cmd.nohlsearch,
  { desc = "Clear highlight for the latest search", silent = true }
)
vim.keymap.set(
  { "n", "v" },
  "<leader><leader>bd",
  function()
    for _, buf in ipairs(vim.fn.getbufinfo()) do
      if (buf.windows == nil or #buf.windows == 0) and buf.bufnr then
        local is_deleted, delete_result = pcall(vim.api.nvim_buf_delete, buf.bufnr, {})

        if not is_deleted then
          vim.bo[buf.bufnr].buflisted = true
          vim.notify(
            "Failed to close the buffer " .. buf.bufnr .. " (" .. buf.name .. "):\n" .. delete_result,
            vim.log.levels.ERROR
          )
        end
      end
    end
  end,
  { desc = "Delete all buffers completely that do not have windows", silent = true }
)

-- Quickfix
--- Open quickfix
vim.keymap.set(
  "n",
  "<leader>co",
  vim.cmd.copen,
  { silent = true }
)

--- Close quickfix
vim.keymap.set(
  "n",
  "<leader>cc",
  vim.cmd.cclose,
  { silent = true }
)

--- Go to the next item in the quickfix list
vim.keymap.set(
  { "n", "v", "i", "c", "t" },
  "<C-M-S-j>",
  vim.cmd.cnext,
  { silent = true }
)

--- Go to the previous item in the quickfix list
vim.keymap.set(
  { "n", "v", "i", "c", "t" },
  "<C-M-S-k>",
  vim.cmd.cprevious,
  { silent = true }
)

-- Diagnostic
local _default_diagnostic_config = {
  underline = false,
  virtual_text = false,
  virtual_lines = false,
  signs = true,
  float = true,
  update_in_insert = true,
  severity_sort = true,
}
vim.diagnostic.config(_default_diagnostic_config)

vim.keymap.set(
  "n",
  "<leader>dn",
  function()
    vim.diagnostic.config({ underline = false })
  end,
  { desc = "Disable all diagnostic underlines", noremap = true, silent = true }
)
vim.keymap.set(
  "n",
  "<leader>de",
  function()
    vim.diagnostic.config({
      underline = {
        severity = vim.diagnostic.severity.ERROR,
      }
    })
  end,
  { desc = "Enable diagnostic underlines only for errors", noremap = true, silent = true }
)
vim.keymap.set(
  "n",
  "<leader>dd",
  function()
    vim.diagnostic.config({
      underline = {
        severity = {
          vim.diagnostic.severity.ERROR,
          vim.diagnostic.severity.INFO,
          vim.diagnostic.severity.HINT,
        }
      }
    })
  end,
  { desc = "Enable diagnostic underlines for errors, info, and hints", noremap = true, silent = true }
)
vim.keymap.set(
  "n",
  "<leader>dh",
  function()
    vim.diagnostic.config({
      underline = true,
    })
  end,
  { desc = "Enable diagnostic underlines for all", noremap = true, silent = true }
)
vim.keymap.set(
  "n",
  "<leader>ds",
  function()
    vim.diagnostic.open_float({
      severity_sort = true,
    })
  end,
  { desc = "Show diagnostics under the cursor", noremap = true, silent = true }
)

--- Populate the quickfix list with diagnostics
vim.keymap.set(
  "n",
  "<leader><leader>cd",
  vim.diagnostic.setqflist,
  { silent = true }
)

-- Manually control search results
vim.opt.incsearch = true
vim.opt.ignorecase = false
vim.opt.infercase = false
vim.opt.smartcase = false

vim.opt.list = true
vim.opt.listchars = {
  tab = "➡⇨",
  space = "⸱",
  trail = "⚬",
  extends = "⤑",
  precedes = "⬸",
  nbsp = "⍽",
}

vim.opt.langremap = false
-- stylua: ignore start
---@format disable-next
vim.opt.langmap = {
  -- Ukrainian 🇺🇦
  "'`",
        "йq", "цw", "уe", "кr", "еt", --[[ | ]] "нy", "гu", "шi", "щo",   "зp",   "х[", "ї]", "ґ\\",
        "фa", "іs", "вd", "аf", "пg", --[[ | ]] "рh", "оj", "лk", "дl",   "ж\\;", "є'",
        "яz", "чx", "сc", "мv",       --[[ | ]] "иb", "тn", "ьm", "б\\,", "ю.",

  "ʼ~",
        "ЙQ", "ЦW", "УE", "КR", "ЕT", --[[ | ]] "НY", "ГU", "ШI", "ЩO", "ЗP", "Х{",   "Ї}", "Ґ\\|",
        "ФA", "ІS", "ВD", "АF", "ПG", --[[ | ]] "РH", "ОJ", "ЛK", "ДL", "Ж:", 'Є\\"',
        "ЯZ", "ЧX", "СC", "МV",       --[[ | ]] "ИB", "ТN", "ЬM", "Б<", "Ю>",

  -- Cyrillic
  "ё`",
        "йq", "цw", "уe", "кr", "еt", --[[ | ]] "нy", "гu", "шi", "щo",   "зp",   "х[", "ъ]",
        "фa", "ыs", "вd", "аf", "пg", --[[ | ]] "рh", "оj", "лk", "дl",   "ж\\;", "э'",
        "яz", "чx", "сc", "мv",       --[[ | ]] "иb", "тn", "ьm", "б\\,", "ю.",

  "Ё~",
        "ЙQ", "ЦW", "УE", "КR", "ЕT", --[[ | ]] "НY", "ГU", "ШI", "ЩO", "ЗP", "Х{",   "Ъ}",
        "ФA", "ЫS", "ВD", "АF", "ПG", --[[ | ]] "РH", "ОJ", "ЛK", "ДL", "Ж:", 'Э\\"',
        "ЯZ", "ЧX", "СC", "МV",       --[[ | ]] "ИB", "ТN", "ЬM", "Б<", "Ю>",
}
-- stylua: ignore end

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
  group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
  callback = function(ev)
    vim.hl.on_yank { timeout = 50 }
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  desc = "Configure help pages",
  group = vim.api.nvim_create_augroup("help-file-type", { clear = true }),
  pattern = "help",
  callback = function(ev)
    vim.opt_local.number = true
    vim.opt_local.relativenumber = true
  end,
})

-- Filetypes
local bkb_filetypes = require("config.bkb-filetypes")
bkb_filetypes.add_bkb_filetypes()

-- nvimpager
if nvimpager then
  nvimpager.maps = false
  vim.deprecate = function() end -- Disable deprecation messages when running in pager, because they mess up the output
end

-- Plugin management

--- Plugins declaration and config
bpu = require("config.infra.utils")

---- Catppuccin
local catppuccin_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.catppuccin",
  {
    -- Config: https://github.com/catppuccin/nvim
    opts = {
      flavour = "auto",
      background = {
        light = "latte",
        dark = "mocha",
      },
      transparent_background = false, -- disables setting the background color.
      show_end_of_buffer = true,
      term_colors = false,
      dim_inactive = {
        enabled = true,          -- dims the background color of inactive window
        shade = "dark",
        percentage = 0.15,       -- percentage of the shade to apply to the inactive window
      },
      styles = {                 -- Handles the styles of general hi groups (see `:h highlight-args`):
        comments = { "italic" }, -- Change the style of comments
        conditionals = { "italic" },
        loops = {},
        functions = {},
        keywords = {},
        strings = {},
        variables = {},
        numbers = {},
        booleans = {},
        properties = {},
        types = {},
        operators = {},
        -- miscs = {}, -- Uncomment to turn off hard-coded styles
      },
      default_integrations = false,
      intergrations = {
        fzf = true,
        gitsigns = true,
        harpoon = true,
        render_markdown = true,
        markdown = true,
        mini = {
          enabled = true,
        },
        dap = true,
        dap_ui = true,
        native_lsp = {
          enabled = true,
          virtual_text = {
            errors = { "italic" },
            hints = { "italic" },
            warnings = { "italic" },
            information = { "italic" },
            ok = { "italic" },
          },
          underlines = {
            errors = { "underline" },
            hints = { "underline" },
            warnings = { "underline" },
            information = { "underline" },
            ok = { "underline" },
          },
          inlay_hints = {
            background = true,
          },
        },
        notify = true,
        semantic_tokens = true,
        nvim_surround = true,
        treesitter_context = true,
        treesitter = true,
        telescope = {
          enabled = true,
          -- style = "",
        },
        which_key = true,
        illuminate = {
          enabled = false,
          lsp = false,
        },
      },
      -- Color customizations
      color_overrides = {
        latte = {
          -- Custom colorscheme based on catppuccin.
          -- The name is: Industrial Summer Paper Sunset.
          crust = "#e0e0e0",
          mantle = "#f0f0f0",
          base = "#ffffff",
          surface0 = "#dddddd",
          surface1 = "#cccccc",
          surface2 = "#bbbbbb",
          overlay0 = "#aaaaaa",
          overlay1 = "#999999",
          overlay2 = "#888888",
          subtext0 = "#202020",
          subtext1 = "#151515",
          text = "#000000",
          rosewater = "#ffbdbd",
          flamingo = "#f184a5",
          pink = "#fd9c9b",
          mauve = "#e085c0",
          red = "#f53d46",
          maroon = "#f87c8f",
          peach = "#cc7000",
          yellow = "#f49106",
          green = "#369900",
          teal = "#2eb8b2",
          sky = "#81b4e4",
          sapphire = "#62a9e9",
          blue = "#3070e8",
          lavender = "#685cd6",
        },
        mocha = {
          -- Custom colorscheme based on catppuccin, but shifted more to the red rather than blue.
          -- It needs a custom name too - Catppuccin Dark Cocoa.
          crust = "#050505",
          mantle = "#101010",
          base = "#202020",
          surface0 = "#383838",
          surface1 = "#454545",
          surface2 = "#505050",
          overlay0 = "#606060",
          overlay1 = "#707070",
          overlay2 = "#808080",
          subtext0 = "#E5E5E5",
          subtext1 = "#F9F9F9",
          text = "#FFFFFF",
          rosewater = "#ead7da",
          flamingo = "#edc4cb",
          pink = "#efb3d1",
          mauve = "#d985e0",
          red = "#db7072",
          maroon = "#e59d99",
          peach = "#f1ad83",
          yellow = "#ead28a",
          green = "#74b96e",
          teal = "#89cdc0",
          sky = "#7cc6de",
          sapphire = "#67b2e4",
          blue = "#668dcc",
          lavender = "#9c9dc9",
        },
      },
    },
    config = function(lazy_plugin, opts)
      -- Call the original plugin's setup code
      local catppuccin = require(lazy_plugin.name)
      local catppuccin_final_opts = vim.tbl_deep_extend("force", catppuccin.default_options, opts)
      catppuccin.setup(catppuccin_final_opts)

      -- Activate the colorscheme
      vim.cmd.colorscheme("catppuccin")
    end,
  }
)

---- plenary
local plenary_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.plenary",
  {}
)

---- mini
local mini_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.mini",
  {
    config = function(lazy_plugin, opts)
      ---- mini.ai
      require("mini.ai").setup({
        -- Docs and config options:
        -- - https://github.com/echasnovski/mini.nvim/blob/main/readmes/mini-ai.md
        -- - :help mini.ai

        -- Table with textobject id as fields, textobject specification as values.
        -- Also use this to disable builtin textobjects. See |MiniAi.config|.
        custom_textobjects = nil,

        -- Module mappings. Use `""` (empty string) to disable one.
        mappings = {
          -- Main textobject prefixes
          around = "a",
          inside = "i",

          -- Next/last variants
          around_next = "an",
          inside_next = "in",
          around_last = "al",
          inside_last = "il",

          -- Move cursor to corresponding edge of `a` textobject
          goto_left = "g[",
          goto_right = "g]",
        },

        -- Number of lines within which textobject is searched
        n_lines = 50,

        -- How to search for object (first inside current line, then inside
        -- neighborhood). One of "cover", "cover_or_next", "cover_or_prev",
        -- "cover_or_nearest", "next", "previous", "nearest".
        search_method = "cover_or_next",

        -- Whether to disable showing non-error feedback
        -- This also affects (purely informational) helper messages shown after
        -- idle time if user input is required.
        silent = false,
      })

      ---- mini.align
      require("mini.align").setup({
        -- Module mappings. Use `""` (empty string) to disable one.
        mappings = {
          start = "ga",
          start_with_preview = "gA",
        },

        -- Modifiers changing alignment steps and/or options
        -- modifiers = {
        --   -- Main option modifiers
        --   ["s"] = --<function: enter split pattern>,
        --   ["j"] = --<function: choose justify side>,
        --   ["m"] = --<function: enter merge delimiter>,

        --   -- Modifiers adding pre-steps
        --   ["f"] = --<function: filter parts by entering Lua expression>,
        --   ["i"] = --<function: ignore some split matches>,
        --   ["p"] = --<function: pair parts>,
        --   ["t"] = --<function: trim parts>,

        --   -- Delete some last pre-step
        --   ["<BS>"] = --<function: delete some last pre-step>,

        --   -- Special configurations for common splits
        --   ["="] = --<function: enhanced setup for "=">,
        --   [","] = --<function: enhanced setup for ",">,
        --   ["|"] = --<function: enhanced setup for "|">,
        --   [" "] = --<function: enhanced setup for " ">,
        -- },

        -- Default options controlling alignment process
        options = {
          split_pattern = "",
          justify_side = "left",
          merge_delimiter = "",
        },

        -- Default steps performing alignment (if `nil`, default is used)
        steps = {
          pre_split = {},
          split = nil,
          pre_justify = {},
          justify = nil,
          pre_merge = {},
          merge = nil,
        },

        -- Whether to disable showing non-error feedback
        -- This also affects (purely informational) helper messages shown after
        -- idle time if user input is required.
        silent = false,
      })

      ---- mini.comment
      require("mini.comment").setup({
        -- Options which control module behavior
        options = {
          -- Function to compute custom "commentstring" (optional)
          custom_commentstring = nil,

          -- Whether to ignore blank lines when commenting
          ignore_blank_line = true,

          -- Whether to ignore blank lines in actions and textobject
          start_of_line = false,

          -- Whether to force single space inner padding for comment parts
          pad_comment_parts = true,
        },

        -- Module mappings. Use `""` (empty string) to disable one.
        mappings = {
          -- Toggle comment (like `gcip` - comment inner paragraph) for both
          -- Normal and Visual modes
          comment = "gc",

          -- Toggle comment on current line
          comment_line = "gcc",

          -- Toggle comment on visual selection
          comment_visual = "gc",

          -- Define "comment" textobject (like `dgc` - delete whole comment block)
          -- Works also in Visual mode if mapping differs from `comment_visual`
          textobject = "gc",
        },

        -- Hook functions to be executed at certain stage of commenting
        -- hooks = {
        --   -- Before successful commenting. Does nothing by default.
        --   pre = function() end,
        --   -- After successful commenting. Does nothing by default.
        --   post = function() end,
        -- },
      })

      ---- mini.move
      require("mini.move").setup({
        -- Module mappings. Use `""` (empty string) to disable one.
        mappings = {
          -- Move visual selection in Visual mode. Defaults are Alt (Meta) + hjkl.
          left = "<M-h>",
          right = "<M-l>",
          down = "<M-j>",
          up = "<M-k>",

          -- Move current line in Normal mode
          line_left = "<M-h>",
          line_right = "<M-l>",
          line_down = "<M-j>",
          line_up = "<M-k>",
        },

        -- Options which control moving behavior
        options = {
          -- Automatically reindent selection during linewise vertical move
          reindent_linewise = true,
        },
      })

      ---- mini.pairs
      require("mini.pairs").setup({
        -- In which modes mappings from this `config` should be created
        modes = { insert = true, command = false, terminal = false },

        -- Global mappings. Each right hand side should be a pair information, a
        -- table with at least these fields (see more in |MiniPairs.map|):
        -- - <action> - one of "open", "close", "closeopen".
        -- - <pair> - two character string for pair to be used.
        -- By default pair is not inserted after `\`, quotes are not recognized by
        -- <CR>, `"` does not insert pair after a letter.
        -- Only parts of tables can be tweaked (others will use these defaults).
        mappings = {
          ["("] = { action = "open", pair = "()", neigh_pattern = "[^\\]." },
          ["["] = { action = "open", pair = "[]", neigh_pattern = "[^\\]." },
          ["{"] = { action = "open", pair = "{}", neigh_pattern = "[^\\]." },

          [")"] = { action = "close", pair = "()", neigh_pattern = "[^\\]." },
          ["]"] = { action = "close", pair = "[]", neigh_pattern = "[^\\]." },
          ["}"] = { action = "close", pair = "{}", neigh_pattern = "[^\\]." },

          ['"'] = { action = "closeopen", pair = '""', neigh_pattern = "[^\\].", register = { cr = false } },
          ["'"] = { action = "closeopen", pair = "''", neigh_pattern = "[^%a\\].", register = { cr = false } },
          ["`"] = { action = "closeopen", pair = "``", neigh_pattern = "[^\\].", register = { cr = false } },
        },
      })

      ---- mini.splitjoin
      require("mini.splitjoin").setup({
        -- Module mappings. Use `""` (empty string) to disable one.
        -- Created for both Normal and Visual modes.
        mappings = {
          toggle = "gS",
          split = "<leader>S",
          join = "<leader>J",
        },

        -- Detection options: where split/join should be done
        detect = {
          -- Array of Lua patterns to detect region with arguments.
          -- Default: { "%b()", "%b[]", "%b{}" }
          brackets = nil,

          -- String Lua pattern defining argument separator
          separator = ",",

          -- Array of Lua patterns for sub-regions to exclude separators from.
          -- Enables correct detection in presence of nested brackets and quotes.
          -- Default: { "%b()", "%b[]", "%b{}", '%b""', "%b''" }
          exclude_regions = nil,
        },

        -- Split options
        -- split = {
        --   hooks_pre = {},
        --   hooks_post = {},
        -- },

        -- -- Join options
        -- join = {
        --   hooks_pre = {},
        --   hooks_post = {},
        -- },
      })

      ---- mini.surround
      require("mini.surround").setup({
        -- Add custom surroundings to be used on top of builtin ones. For more
        -- information with examples, see `:h MiniSurround.config`.
        -- custom_surroundings = nil,

        -- Duration (in ms) of highlight when calling `MiniSurround.highlight()`
        highlight_duration = 500,

        -- Module mappings. Use `""` (empty string) to disable one.
        mappings = {
          add = "<leader>sa",            -- Add surrounding in Normal and Visual modes
          delete = "<leader>sd",         -- Delete surrounding
          find = "<leader>sf",           -- Find surrounding (to the right)
          find_left = "<leader>sF",      -- Find surrounding (to the left)
          highlight = "<leader>sh",      -- Highlight surrounding
          replace = "<leader>sr",        -- Replace surrounding
          update_n_lines = "<leader>sn", -- Update `n_lines`

          suffix_last = "l",             -- Suffix to search with "prev" method
          suffix_next = "n",             -- Suffix to search with "next" method
        },

        -- Number of lines within which surrounding is searched
        n_lines = 20,

        -- Whether to respect selection type:
        -- - Place surroundings on separate lines in linewise mode.
        -- - Place surroundings on each line in blockwise mode.
        respect_selection_type = true,

        -- How to search for surrounding (first inside current line, then inside
        -- neighborhood). One of "cover", "cover_or_next", "cover_or_prev",
        -- "cover_or_nearest", "next", "prev", "nearest". For more details,
        -- see `:h MiniSurround.config`.
        search_method = "cover",

        -- Whether to disable showing non-error feedback
        -- This also affects (purely informational) helper messages shown after
        -- idle time if user input is required.
        silent = false,

        custom_surroundings = {
          ["("] = { output = { left = "(", right = ")" } },
          [")"] = { output = { left = "( ", right = " )" } },
          ["["] = { output = { left = "[", right = "]" } },
          ["]"] = { output = { left = "[ ", right = " ]" } },
          ["{"] = { output = { left = "{", right = "}" } },
          ["}"] = { output = { left = "{ ", right = " }" } },
          ["<"] = { output = { left = "<", right = ">" } },
          [">"] = { output = { left = "< ", right = " >" } },
        },
      })

      ---- mini.basics
      require("mini.basics").setup({
        -- Options. Set to `false` to disable.
        options = {
          -- Basic options ('number', 'ignorecase', and many more)
          basic = true,

          -- Extra UI features ('winblend', 'listchars', 'pumheight', ...)
          extra_ui = false,

          -- Presets for window borders ('single', 'double', ...)
          win_borders = 'default',
        },

        -- Mappings. Set to `false` to disable.
        mappings = {
          -- Basic mappings (better 'jk', save with Ctrl+S, ...)
          basic = true,

          -- Prefix for mappings that toggle common options ('wrap', 'spell', ...).
          -- Supply empty string to not create these mappings.
          option_toggle_prefix = [[\]],

          -- Window navigation with <C-hjkl>, resize with <C-arrow>
          windows = false,

          -- Move cursor in Insert, Command, and Terminal mode with <M-hjkl>
          move_with_alt = false,
        },

        -- Autocommands. Set to `false` to disable
        autocommands = {
          -- Basic autocommands (highlight on yank, start Insert in terminal, ...)
          basic = false,

          -- Set 'relativenumber' only in linewise and blockwise Visual mode
          relnum_in_visual_mode = false,
        },

        -- Whether to disable showing non-error feedback
        silent = false,
      })

      ---- mini.cursorword
      require("mini.cursorword").setup({
        -- Set `vim.g.minicursorword_disable` or `vim.b.minicursorword_disable` to `false` to disable globally or locally respectively.

        -- Delay (in ms) between when cursor moved and when highlighting appeared
        delay = 100,
      })

      ---- mini.statusline
      require("mini.statusline").setup({
        -- Content of statusline as functions which return statusline string. See
        -- `:h statusline` and code of default contents (used instead of `nil`).
        -- content = {
        --   -- Content for active window
        --   active = nil,
        --   -- Content for inactive window(s)
        --   inactive = nil,
        -- },

        -- Whether to use icons by default
        use_icons = true,

        -- Whether to set Vim's settings for statusline (make it always shown)
        set_vim_settings = true,
      })

      ---- mini.trailspace
      require("mini.trailspace").setup({
        -- Highlight only in normal buffers (ones with empty 'buftype'). This is
        -- useful to not show trailing whitespace where it usually doesn't matter.
        only_in_normal_buffers = true,
      })

      ----- mini.trailspace keymaps
      vim.keymap.set("n", "<leader><leader>tw", MiniTrailspace.trim)
      vim.keymap.set("n", "<leader><leader>tl", MiniTrailspace.trim_last_lines)
      vim.keymap.set(
        "n",
        "<leader><leader>ta",
        function()
          MiniTrailspace.trim()
          MiniTrailspace.trim_last_lines()
        end
      )

      ---- mini.icons
      require("mini.icons").setup({
        -- Icon style: 'glyph' or 'ascii'
        style = 'glyph',

        -- Customize per category. See `:h MiniIcons.config` for details.
        -- default   = {},
        -- directory = {},
        -- extension = {},
        -- file      = {},
        -- filetype  = {},
        -- lsp       = {},
        -- os        = {},

        -- Control which extensions will be considered during "file" resolution
        use_file_extension = function(ext, file) return true end,
      })
    end,
  }
)

---- nvim-treesitter-context
local nvim_treesitter_context_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-treesitter-context",
  {
    dependencies = {
      "nvim-treesitter"
    },
    opts = {
      -- https://github.com/nvim-treesitter/nvim-treesitter-context?tab=readme-ov-file#configuration
      enable = true,            -- Enable this plugin (Can be enabled/disabled later via commands)
      multiwindow = false,      -- Enable multiwindow support.
      max_lines = 5,            -- How many lines the window should span. Values <= 0 mean no limit.
      min_window_height = 0,    -- Minimum editor window height to enable context. Values <= 0 mean no limit.
      line_numbers = true,
      multiline_threshold = 20, -- Maximum number of lines to show for a single context
      trim_scope = "outer",     -- Which context lines to discard if `max_lines` is exceeded. Choices: "inner", "outer"
      mode = "cursor",          -- Line used to calculate context. Choices: "cursor", "topline"
      -- Separator between context and content. Should be a single character string, like "-".
      -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
      separator = nil,
      zindex = 20,     -- The Z-index of the context window
      on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
    },
    config = function(lazy_plugin, opts)
      local ts_context = require("treesitter-context")
      ts_context.setup(opts)

      -- Keymappings
      vim.keymap.set(
        "n",
        "<leader><leader>gc",
        function() ts_context.go_to_context(vim.v.count1) end,
        { silent = true }
      )
    end,
  }
)

---- nvim-treesitter-textobjects
local nvim_treesitter_textobjects_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-treesitter-textobjects",
  {
    dependencies = {
      "nvim-treesitter"
    },
    opts = {
      -- https://github.com/nvim-treesitter/nvim-treesitter-textobjects
      select = {
        enable = true,
        lookahead = true,
        keymaps = {
          ["af"] = "@function.outer",
          ["if"] = "@function.inner",
          ["ac"] = "@comment.outer",
          ["ic"] = "@comment.inner",
          ["ab"] = "@block.outer",
          ["ib"] = "@block.inner",
          ["as"] = {
            query = "@local.scope",
            query_group = "locals",
            desc = "Select language scope",
          },
        },
        selection_modes = {},
        include_surrounding_whitespace = false, -- Note: can also be a function to have different behaviors for queries and selection modes
      },
      swap = {
        enable = true,
        swap_next = {
          ["<leader><leader>abn"] = "@block.outer",
          ["<leader><leader>abP"] = "@block.outer",
          ["<leader><leader>ibn"] = "@block.inner",
          ["<leader><leader>ibP"] = "@block.inner",
          ["<leader><leader>afn"] = "@function.outer",
          ["<leader><leader>afP"] = "@function.outer",
          ["<leader><leader>ifn"] = "@function.inner",
          ["<leader><leader>ifP"] = "@function.inner",
        },
        swap_previous = {
          ["<leader><leader>abp"] = "@block.outer",
          ["<leader><leader>abN"] = "@block.outer",
          ["<leader><leader>ibp"] = "@block.inner",
          ["<leader><leader>ibN"] = "@block.inner",
          ["<leader><leader>afp"] = "@function.outer",
          ["<leader><leader>afN"] = "@function.outer",
          ["<leader><leader>ifp"] = "@function.inner",
          ["<leader><leader>ifN"] = "@function.inner",
        },
      },
      move = {
        enable = true,
        set_jumps = true,
        goto_next_start = {
          ["]m"] = "@function.inner",
          ["]]"] = "@block.outer",
        },
        goto_next_end = {
          ["]M"] = "@function.inner",
          ["]}"] = "@block.outer",
        },
        goto_previous_start = {
          ["[m"] = "@function.inner",
          ["[["] = "@block.outer",
        },
        goto_previous_end = {
          ["[M"] = "@function.inner",
          ["[{"] = "@block.outer",
        },
      },
      lsp_interop = {
        enable = true,
        floating_preview_opts = {
          border = "shadow",
        },
        peek_definition_code = {}
      },
    },
  }
)

---- nvim-treesitter
local nvim_treesitter_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-treesitter",
  {
    config = function(lazy_plugin, opts)
      local treesitter = require("nvim-treesitter")

      treesitter.setup({
        install_dir = vim.fn.stdpath("data") .. "/site",

        -- This configuration is for 0.10.0 version of the plugin
        -- (https://github.com/nvim-treesitter/nvim-treesitter/tree/v0.10.0)
        -- and is not supported on the version that supports nvim 0.12+
        -- highlight = {
        --   enable = true,
        --   -- Disable highlighting for big files
        --   disable = function(lang, bufnr)
        --     local max_filesize_bytes = 2 * 1024 * 1024 -- 2 MB
        --     local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(bufnr))
        --     if ok and stats and stats.size > max_filesize_bytes then
        --       return true
        --     end

        --     return false
        --   end,

        --   -- Disable native vim highilighitng for the filetypes that have treesitter grammars
        --   additional_vim_regex_highlighting = false,
        -- },

        -- incremental_selection = {
        --   enable = true,
        --   keymaps = {
        --     init_selection = "<leader>vv",
        --     node_incremental = "<leader>vk",
        --     node_decremental = "<leader>vj",
        --     scope_incremental = "<leader>vp",
        --   },
        -- },

        -- indent = {
        --   enable = true
        -- },
      })

      local ts_syntaxes_ensure_installed = {
        -- General
        "comment",

        -- Development
        --- Programming languages
        "c",
        "rust",
        "llvm",
        "lua",
        "haskell",
        "perl",

        --- C++
        "cpp",
        "doxygen",

        --- Zig
        "zig",
        "ziggy",
        "ziggy_schema",

        ---- Python
        "python",
        "requirements",
        "jinja",
        "jinja_inline",

        ---- Go
        "go",
        "gosum",
        "gomod",
        "gotmpl",

        ---- JVM
        "java",
        -- Will possibly be avaialble after 0.9.3
        -- "javadoc",
        "scala",
        "kotlin",

        --- System scripting
        "bash",

        --- Formal

        ---- Model verification
        "tlaplus",

        ---- Proof
        "idris",

        --- High-performance computing
        "cuda",

        --- Hardware definition
        "systemverilog",
        "vhdl",

        --- Web stack
        "javascript",
        "typescript",
        "tsx",
        "html",
        "css",
        "scss",

        --- Query languages
        "promql",
        "sql",

        --- Protobuf
        "proto",

        --- Markdown
        "markdown",
        "markdown_inline",

        --- TeX
        "latex",
        "bibtex",

        -- nvim
        "vim",
        "vimdoc",

        --- Treesitter
        "query",

        -- Build systems
        "cmake",
        "make",
        "ninja",
        "starlark",

        -- DevOps
        "hcl",
        "terraform",
        "cue",
        "jsonnet",
        "helm",
        "dockerfile",
        "nix",

        --- Configuration formats for tools
        "editorconfig",
        "ssh_config",

        -- Policies
        "rego",

        -- Configuration format
        "hocon",
        "ini",
        "toml",
        "yaml",

        -- Data
        "csv",
        "xml",

        --- JSON
        "json",
        "json5",
        "hjson",

        -- CLI tools
        "diff",
        "jq",

        --- Git
        "git_config",
        "git_rebase",
        "gitattributes",
        "gitcommit",
        "gitignore",

        -- Protocols
        "http",

        -- System configuration
        "udev",
      }

      treesitter.install(ts_syntaxes_ensure_installed)

      -- Function to check if treesitter parser exists for the current buffer's filetype
      local function buffer_has_treesitter_parser(bufnr)
        local bufnr = bufnr or vim.fn.bufnr("%")
        local buf_ft = ""
        if vim.fn.bufexists(bufnr) == 0 then
          return false
        else
          buf_ft = vim.bo[bufnr].filetype

          if buf_ft == "" then
            return false
          end
        end

        -- try to get parser for the current filetype
        local _, parser = pcall(vim.treesitter.get_parser, bufnr, buf_ft)

        if parser then
          return true
        else
          return false
        end
      end

      local treesitter_folding_expected_foldmethod = "expr"
      local treesitter_folding_expected_foldexpr = "v:lua.vim.treesitter.foldexpr()"
      local treesitter_folding_expected_foldlevel = 99
      local bkb_prev_foldmethod_buffer_var = "bkb_prev_foldmethod"
      local bkb_prev_foldexpr_buffer_var = "bkb_prev_foldexpr"
      local bkb_prev_foldlevel_buffer_var = "bkb_prev_foldlevel"

      local function try_enable_treesitter_folding(bufnr)
        local bufnr = bufnr or vim.fn.bufnr("%")

        if buffer_has_treesitter_parser(bufnr) then
          local win_id = vim.fn.bufwinid(bufnr)
          if win_id ~= -1 then
            local current_foldmethod = vim.wo[win_id].foldmethod
            local current_foldexpr = vim.wo[win_id].foldexpr
            local current_foldlevel = vim.wo[win_id].foldlevel

            local bkb_prev_foldmethod_ok, prev_foldmethod = pcall(
              vim.api.nvim_buf_get_var,
              bufnr,
              bkb_prev_foldmethod_buffer_var
            )
            local bkb_prev_foldexpr_ok, prev_foldexpr = pcall(
              vim.api.nvim_buf_get_var,
              bufnr,
              bkb_prev_foldexpr_buffer_var
            )
            local bkb_prev_foldlevel_ok, prev_foldlevel = pcall(
              vim.api.nvim_buf_get_var,
              bufnr,
              bkb_prev_foldlevel_buffer_var
            )
            local bkb_prev_vars_ok = (
              bkb_prev_foldmethod_ok and
              bkb_prev_foldexpr_ok and
              bkb_prev_foldlevel_ok
            )

            if not bkb_prev_vars_ok then
              vim.api.nvim_buf_set_var(bufnr, bkb_prev_foldmethod_buffer_var, current_foldmethod)
              vim.api.nvim_buf_set_var(bufnr, bkb_prev_foldexpr_buffer_var, current_foldexpr)
              vim.api.nvim_buf_set_var(bufnr, bkb_prev_foldlevel_buffer_var, current_foldlevel)
            end

            -- Enable treesitter folding
            vim.wo[win_id].foldmethod = treesitter_folding_expected_foldmethod
            vim.wo[win_id].foldexpr = treesitter_folding_expected_foldexpr
            vim.wo[win_id].foldlevel = treesitter_folding_expected_foldlevel
          end
        end
      end

      local function try_disable_treesitter_folding(bufnr)
        local bufnr = bufnr or vim.fn.bufnr("%")

        local win_id = vim.fn.bufwinid(bufnr)
        if win_id ~= -1 then
          local bkb_prev_foldmethod_ok, prev_foldmethod = pcall(
            vim.api.nvim_buf_get_var,
            bufnr,
            bkb_prev_foldmethod_buffer_var
          )
          local bkb_prev_foldexpr_ok, prev_foldexpr = pcall(
            vim.api.nvim_buf_get_var,
            bufnr,
            bkb_prev_foldexpr_buffer_var
          )
          local bkb_prev_foldlevel_ok, prev_foldlevel = pcall(
            vim.api.nvim_buf_get_var,
            bufnr,
            bkb_prev_foldlevel_buffer_var
          )
          local bkb_prev_vars_ok = (
            bkb_prev_foldmethod_ok and
            bkb_prev_foldexpr_ok and
            bkb_prev_foldlevel_ok
          )

          if bkb_prev_vars_ok then
            -- Revert the folding configuration back
            vim.wo[win_id].foldmethod = prev_foldmethod
            vim.wo[win_id].foldexpr = prev_foldexpr
            vim.wo[win_id].foldlevel = prev_foldlevel

            -- Delete the previous variables from the buffer
            local _, _ = pcall(vim.api.nvim_buf_del_var, bufnr, bkb_prev_foldmethod_buffer_var)
            local _, _ = pcall(vim.api.nvim_buf_del_var, bufnr, bkb_prev_foldexpr_buffer_var)
            local _, _ = pcall(vim.api.nvim_buf_del_var, bufnr, bkb_prev_foldlevel_buffer_var)
          end
        end
      end

      local function is_treesitter_folding_enabled(bufnr)
        local bufnr = bufnr or vim.fn.bufnr("%")

        local bkb_prev_foldmethod_ok, _ = pcall(
          vim.api.nvim_buf_get_var,
          bufnr,
          bkb_prev_foldmethod_buffer_var
        )
        local bkb_prev_foldexpr_ok, _ = pcall(
          vim.api.nvim_buf_get_var,
          bufnr,
          bkb_prev_foldexpr_buffer_var
        )
        local bkb_prev_foldlevel_ok, _ = pcall(
          vim.api.nvim_buf_get_var,
          bufnr,
          bkb_prev_foldlevel_buffer_var
        )
        return (
          bkb_prev_foldmethod_ok and
          bkb_prev_foldexpr_ok and
          bkb_prev_foldlevel_ok
        )
      end

      -- Function to toggle treesitter folding for the current buffer
      local function try_toggle_treesitter_folding(bufnr)
        local bufnr = bufnr or vim.fn.bufnr("%")

        if is_treesitter_folding_enabled(bufnr) then
          try_disable_treesitter_folding(bufnr)
        else
          try_enable_treesitter_folding(bufnr)
        end
      end

      -- Command to toggle treesitter folding
      vim.api.nvim_create_user_command(
        "BkbTSToggleFolding",
        function(opts) try_toggle_treesitter_folding() end,
        {
          desc =
          [[Try to toggle options that enable treesitter folding in the current window if the current buffer has a treesitter parser.

          Note: use `zx` followed by reloading the buffer contents (`:e`) to reset folds.]]
        }
      )
      vim.api.nvim_create_user_command(
        "BkbTSEnableFolding",
        function(opts) try_enable_treesitter_folding() end,
        {
          desc =
          [[Try to set option to enable treesitter folding in the current window if the current buffer has a treesitter parser. If successfuly, the function will save the current folding options to the buffer vars so that they can be restored when user wants to disable treesitter folding.

          Note: use `zx` followed by reloading the buffer contents (`:e`) to reset folds.]]
        }
      )
      vim.api.nvim_create_user_command(
        "BkbTSDisableFolding",
        function(opts) try_disable_treesitter_folding() end,
        {
          desc =
          [[Try to revert the folding options to their previous values before enabling treesitter folding in the current window if the current buffer has a treesitter parser.

          Note: use `zx` followed by reloading the buffer contents (`:e`) to reset folds.]]
        }
      )

      -- Autocmds
      --- Enable treesitter highlighting
      vim.api.nvim_create_autocmd(
        { "FileType" },
        {
          desc = "Activate treesitter highlighting",
          group = vim.api.nvim_create_augroup("bkb-treesitter-activate", { clear = true }),
          callback = function(ev)
            if buffer_has_treesitter_parser(ev.buf) then
              vim.treesitter.start()
            end
          end,
        }
      )

      --- Try enableing treesitter folding automatically
      vim.api.nvim_create_autocmd(
        {
          "BufWinEnter",
          "FileType"
        },
        {
          desc = "Activate treesitter-based folding in windows that host buffers that have treesitter grammars",
          group = vim.api.nvim_create_augroup("bkb-treesitter-folding", { clear = true }),
          callback = function(ev)
            -- Small delay to ensure neovim initialized buffer properly:
            -- - 'filetype' property is set.
            -- - The buffer is fully loaded.
            -- - Treesitter parser is initialized.
            -- Alternatively, users should run :BkbTSToggleFolding manipulate the treesitter folding
            vim.defer_fn(function() try_enable_treesitter_folding(ev.buf) end, 100)
          end,
        }
      )
    end,
  }
)

---- nvim-notify
local nvim_notify_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-notify",
  {
    opts = {
      level = "INFO",
      timeout = 3000,
      icons = {
        DEBUG = "",
        ERROR = "",
        INFO = "",
        TRACE = "✎",
        WARN = "",
      },
      time_formats = {
        notification = "%T",
        notification_history = "%FT%T"
      },
      render = "default",
      stages = "fade",
      fps = 10,
      top_down = false,
      max_width = 50,
      minimum_width = 50,
    },
    config = function(lazy_plugin, opts)
      local notify = require("notify")
      vim.notify = notify

      notify.setup(opts)
    end,
  }
)

---- LuaSnip
local luasnip_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.luasnip",
  {
    opts = {
      -- https://github.com/L3MON4D3/LuaSnip/blob/master/DOC.md
      update_events = { "TextChanged", "TextChangedI" },
      enable_autosnippets = true,
      ext_opts = {},
    },
    config = function(lazy_plugin, opts)
      local ls = require(lazy_plugin.name)
      local ls_loaders = require("luasnip.loaders")
      local ls_lua_loader = require("luasnip.loaders.from_lua")
      ls.setup(opts)

      -- Load snippets
      ls_lua_loader.lazy_load({
        paths = nil, -- Makes LuaSnip load snippets from ${RUNTIMEPATH}/luasnippets directory
        autocmd = false,
        libuv = true,
      })

      -- Set keybindings
      -- Expand snippet
      vim.keymap.set(
        { "i" },
        "<C-K>",
        function()
          if ls.expand_or_jumpable() then
            ls.expand_or_jump()
          end
        end,
        { silent = true }
      )
      -- Jump fowrard in snippet
      vim.keymap.set(
        { "i", "s" },
        "<C-J>",
        function() ls.jump(1) end,
        { silent = true }
      )
      -- Jump backward in snippet
      vim.keymap.set(
        { "i", "s" },
        "<C-H>",
        function() ls.jump(-1) end,
        { silent = true }
      )
      -- Change the active snippet choice
      vim.keymap.set(
        { "i", "s" },
        "<C-x>",
        function()
          if ls.choice_active() then ls.change_choice(1) end
        end,
        { silent = true }
      )

      -- Select snippets to edit
      vim.keymap.set(
        "n",
        "<leader><leader>se",
        function()
          ls_loaders.edit_snippet_files({
            edit = function(selected_snippet_path)
              vim.cmd("tabedit " .. selected_snippet_path)
            end
          })
        end,
        { silent = true }
      )
    end
  }
)

---- colorful-menu.nvim
local colorful_menu_nvim_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.colorful-menu",
  {
    opts = {
      -- Not setting any options by default
      -- https://github.com/xzbdmw/colorful-menu.nvim#installation
    }
  }
)

---- blink.cmp
local blinkcmp_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.blink-cmp",
  {
    dependencies = {
      "luasnip",
      "colorful-menu",
    },
    opts = {
      -- https://cmp.saghen.dev/configuration/reference
      appearance = {
        nerd_font_variant = "mono",
      },
      sources = {
        default = {
          "lsp",
          "snippets",
          "buffer",
          "path",
        },
        providers = {
          snippets = {
            -- For `snippets.preset == 'luasnip'`
            opts = {
              use_show_condition = true,
              show_autosnippets = true,
              prefer_doc_trig = false,
            },
          },
        },
      },
      completion = {
        keyword = {
          range = "prefix",
        },
        trigger = {
          prefetch_on_insert = false,
          show_in_snippet = false,
          show_on_backspace = false,
          show_on_backspace_in_keyword = false,
          show_on_backspace_after_accept = false,
          show_on_backspace_after_insert_enter = false,
          show_on_keyword = false,
          show_on_trigger_character = false,
          show_on_accept_on_trigger_character = false,
          show_on_insert_on_trigger_character = false,
          show_on_insert = false,
          show_on_blocked_trigger_characters = { " ", "\n", "\t", },
          show_on_x_blocked_trigger_characters = {
            "'", '"', "(", "{", "[",
          },
        },
        list = {
          max_items = 200,
          selection = {
            preselect = true,
            auto_insert = false,
          },
          cycle = {
            from_bottom = true,
            from_top = true,
          },
        },
        accept = {
          dot_repeat = false,
          create_undo_point = true,
          resolve_timeout_ms = 100,
          auto_brackets = {
            enabled = true,
            default_brackets = { "(", ")" },
            override_brackets_for_filetypes = {},
            kind_resolution = {
              enabled = true,
              blocked_filetypes = { "typescriptreact", "javascriptreact", "vue" },
            },
            semantic_token_resolution = {
              enabled = true,
              blocked_filetypes = { "java" },
              timeout_ms = 400,
            }
          },
        },
        menu = {
          enabled = true,
          auto_show = true,
          min_width = 15,
          max_height = 10,
          scrollbar = true,
          draw = {
            -- Taken from https://github.com/xzbdmw/colorful-menu.nvim?
            -- We don't need label_description now because label and label_description are already combined together in label by colorful-menu.nvim.
            columns = { { "kind_icon" }, { "label", "label_description", gap = 1 } },
            components = {
              label = {
                width = { fill = true, max = 60 },
                text = function(ctx)
                  local highlights_info = require("colorful-menu").blink_highlights(ctx)
                  if highlights_info ~= nil then
                    -- Or you want to add more item to label
                    return highlights_info.label
                  else
                    return ctx.label
                  end
                end,
                highlight = function(ctx)
                  local highlights = {}
                  local highlights_info = require("colorful-menu").blink_highlights(ctx)
                  if highlights_info ~= nil then
                    highlights = highlights_info.highlights
                  end
                  for _, idx in ipairs(ctx.label_matched_indices) do
                    table.insert(highlights, { idx, idx + 1, group = "BlinkCmpLabelMatch" })
                  end
                  -- Do something else
                  return highlights
                end,
              },
              label_description = {
                width = { max = 30 },
                text = function(ctx) return ctx.label_description end,
                highlight = 'BlinkCmpLabelDescription',
              },
              source_name = {
                width = { max = 30 },
                text = function(ctx) return ctx.source_name end,
                highlight = 'BlinkCmpSource',
              },
              source_id = {
                width = { max = 30 },
                text = function(ctx) return ctx.source_id end,
                highlight = 'BlinkCmpSource',
              },
            },
          },
        },
        documentation = {
          auto_show = false,
          auto_show_delay_ms = 500,
        },
        ghost_text = {
          enabled = true,
          show_with_selection = true,
          show_without_selection = false,
          show_with_menu = true,
          show_without_menu = false,
        },
      },
      signature = {
        enabled = true,
        trigger = {
          enabled = true,
          show_on_keyword = false,
          show_on_trigger_character = false,
          show_on_insert = false,
          show_on_insert_on_trigger_character = false,
        },
        window = {
          min_width = 1,
          max_width = 100,
          max_height = 10,
          direction_priority = { 'n', 's' },
          treesitter_highlighting = true,
          show_documentation = true,
        },
      },
      snippets = {
        preset = "luasnip",
      },
      fuzzy = {
        implementation = "prefer_rust_with_warning",
        use_proximity = true,
        frecency = {
          enabled = true,
          unsafe_no_lock = false,
        },
        sorts = {
          "exact",
          "score",
          "sort_text",
        },
        prebuilt_binaries = {
          download = true,
          ignore_version_mismatch = false,
          force_version = nil,
          force_system_triple = nil,
          proxy = {
            from_env = true,
            url = nil,
          },
        },
      },
      keymap = {
        preset = "none",

        ["<C-space>"] = { "show" },

        ["<C-Y>"] = { "select_and_accept" },

        ["<Up>"] = { "select_prev", "fallback" },
        ["<Down>"] = { "select_next", "fallback" },
        ["<C-P>"] = { "select_prev", "fallback_to_mappings" },
        ["<C-N>"] = { "select_next", "fallback_to_mappings" },

        -- Do not enable tabs to navigate snippets
        -- ["<Tab>"] = { "snippet_forward", "fallback" },
        -- ["<S-Tab>"] = { "snippet_backward", "fallback" },

        ["<C-B>"] = { "scroll_documentation_up", "fallback" },
        ["<C-F>"] = { "scroll_documentation_down", "fallback" },

        ["<C-1>"] = { "hide_documentation", "show_documentation" },
        ["<C-2>"] = { "hide_signature", "show_signature" },
      },
    },
  }
)

---- nvim-lspconfig
vim.keymap.set(
  "n",
  "<leader><leader>lr",
  function()
    local Set = require("bkblib.utils.set")

    local buffers_to_restart = Set.mk({})

    local buf_clients = vim.lsp.get_clients({ bufnr = 0 })
    for _, c in ipairs(buf_clients) do
      for bufnr, is_atttached in pairs(c.attached_buffers) do
        if is_atttached then
          buffers_to_restart = buffers_to_restart + bufnr
        end
      end

      c:stop()
    end

    for b, _ in buffers_to_restart:pairs() do
      vim.api.nvim_buf_call(b, function()
        vim.cmd.edit()
      end)
    end
  end,
  {
    desc = "Restart all LSPs for the current buffer and reopen all buffers that were connected to the LSP",
    silent = true
  }
)

----- Toggle inlay hints
vim.keymap.set(
  "n",
  "<leader><leader>lh",
  function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
  end,
  { silent = true }
)

----- Toggle virtual text (disabled by default to minimize distructions)
vim.keymap.set(
  "n",
  "<leader><leader>dv",
  function()
    local current_virtual_text = vim.diagnostic.config().virtual_text

    if type(current_virtual_text) == "boolean" then
      vim.diagnostic.config({ virtual_text = not current_virtual_text, })
    end
  end,
  { silent = true }
)

local nvim_lspconfig_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-lspconfig",
  {
    dependencies = {
      "nvim-notify", -- Because the setup uses nvim-notify to display LSP server to client messages
      "luasnip",     -- So that nvim LSP client can parse LSP server snippets
      "blink.cmp",   -- Some LSP completions require a completion and snippet engine to complete and expand snippets
    },
    config = function(lazy_plugin, opts)
      local notify = require("notify")
      local blink_cmp = require("blink.cmp")
      local bkb_lsp_config = require("config.infra.lsp")
      local format = require("bkblib.format")
      bkb_lsp_config.bkb_setup_suppotred_lsp_servers({
        notify = notify,
        blink_cmp = blink_cmp,
        format = format,
      })

      vim.keymap.set("n", "<leader>lf", function() format.format({ force = true }) end, { silent = true })

      vim.keymap.set("n", "<leader>ltf", function() format.toggle({ global = false }) end, { silent = true })
      vim.keymap.set("n", "<leader><leader>ltf", function() format.toggle({ global = true }) end, { silent = true })

      vim.keymap.set("n", "<leader><leader>lef", function() format.set_global_autoformat(true) end, { silent = true })
      vim.keymap.set("n", "<leader><leader>ldf", function() format.set_global_autoformat(false) end, { silent = true })
    end
  }
)

---- nvim-nio
local nvim_dap_ui_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-nio",
  {
    config = function(lazy_plugin, opts) end
  }
)

---- nvim-dap
local nvim_dap_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-dap",
  {
    dependencies = {
      "nvim-dap-virtual-text",
    },
    config = function(lazy_plugin, opts)
      local dap = require(lazy_plugin.name)

      -- Define keybindings for debugging
      vim.keymap.set("n", "<leader>bb", dap.toggle_breakpoint)
      vim.keymap.set("n", "<leader>bc", dap.clear_breakpoints)
      vim.keymap.set("n", "<leader>bg", dap.run_to_cursor)

      vim.keymap.set("n", "<F1>", dap.continue)
      vim.keymap.set("n", "<F2>", dap.step_into)
      vim.keymap.set("n", "<F3>", dap.step_over)
      vim.keymap.set("n", "<F4>", dap.step_out)
      vim.keymap.set("n", "<F5>", dap.step_back)
    end
  }
)

---- nvim-dap-ui
local nvim_dap_ui_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-dap-ui",
  {
    dependencies = {
      "dap",
      "nvim-dap-virtual-text",
      "nvim-nio",
    },
    opts = {
      controls = {
        element = "repl",
        enabled = true,
        icons = {
          disconnect = "",
          pause = "",
          play = "",
          run_last = "",
          step_back = "",
          step_into = "",
          step_out = "",
          step_over = "",
          terminate = ""
        }
      },
      element_mappings = {},
      expand_lines = true,
      floating = {
        border = "single",
        mappings = {
          close = { "q", "<Esc>" }
        }
      },
      force_buffers = true,
      icons = {
        collapsed = "",
        current_frame = "",
        expanded = ""
      },
      layouts = { {
        elements = { {
          id = "scopes",
          size = 0.25
        }, {
          id = "breakpoints",
          size = 0.25
        }, {
          id = "stacks",
          size = 0.25
        }, {
          id = "watches",
          size = 0.25
        } },
        position = "left",
        size = 40
      }, {
        elements = { {
          id = "repl",
          size = 0.5
        }, {
          id = "console",
          size = 0.5
        } },
        position = "bottom",
        size = 10
      } },
      mappings = {
        edit = "e",
        expand = { "<CR>", "<2-LeftMouse>" },
        open = "o",
        remove = "d",
        repl = "r",
        toggle = "t"
      },
      render = {
        indent = 1,
        max_value_lines = 100
      }
    },
    config = function(lazy_plugin, opts)
      -- Call the original plugin's setup code
      local ui = require(lazy_plugin.name)
      local dap_virt_text = require("nvim-dap-virtual-text")
      ui.setup(opts)

      -- Open and close UI autommatically when starting debugging
      local dap = require("dap")
      dap.listeners.before.attach.dapui_config = function()
        ui.open()
      end
      dap.listeners.before.launch.dapui_config = function()
        ui.open()
      end
      dap.listeners.before.event_terminated.dapui_config = function()
        ui.close()
      end
      dap.listeners.before.event_exited.dapui_config = function()
        ui.close()
      end

      -- Set keynidnings
      vim.keymap.set("n", "<leader><leader>bo", function()
        ui.open({ reset = true })
      end)
      vim.keymap.set("n", "<leader><leader>bc", function()
        ui.close()
        dap_virt_text.refresh()
      end)
      --- Eval var under cursor
      vim.keymap.set("n", "<leader>?", function()
        ui.eval(nil, { enter = true })
      end)
    end
  }
)

---- nvim-dap-virtual-text
local nvim_dap_virtual_text_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-dap-virtual-text",
  {
    opts = {
      enabled = true,                     -- enable this plugin (the default)
      enabled_commands = true,            -- create commands DapVirtualTextEnable, DapVirtualTextDisable, DapVirtualTextToggle, (DapVirtualTextForceRefresh for refreshing when debug adapter did not notify its termination)
      highlight_changed_variables = true, -- highlight changed values with NvimDapVirtualTextChanged, else always NvimDapVirtualText
      highlight_new_as_changed = false,   -- highlight new variables in the same way as changed variables (if highlight_changed_variables)
      show_stop_reason = true,            -- show stop reason when stopped for exceptions
      commented = false,                  -- prefix virtual text with comment string
      only_first_definition = true,       -- only show virtual text at first definition (if there are multiple)
      all_references = false,             -- show virtual text on all all references of the variable (not only definitions)
      clear_on_continue = false,          -- clear virtual text on "continue" (might cause flickering when stepping)
      --- A callback that determines how a variable is displayed or whether it should be omitted
      --- @param variable Variable https://microsoft.github.io/debug-adapter-protocol/specification#Types_Variable
      --- @param buf number
      --- @param stackframe dap.StackFrame https://microsoft.github.io/debug-adapter-protocol/specification#Types_StackFrame
      --- @param node userdata tree-sitter node identified as variable definition of reference (see `:h tsnode`)
      --- @param options nvim_dap_virtual_text_options Current options for nvim-dap-virtual-text
      --- @return string|nil A text how the virtual text should be displayed or nil, if this variable shouldn't be displayed
      display_callback = function(variable, buf, stackframe, node, options) -- Taken from https://github.com/tjdevries/config.nvim/blob/85172d183c18968c6995ab7f9346a0551d47948c/lua/custom/plugins/dap.lua#L20-L33
        local name = string.lower(variable.name)
        local value = string.lower(variable.value)
        if name:match("secret") or name:match("api") or name:match("token") or value:match("secret") or value:match("api") then
          return "*****"
        end

        if #variable.value > 15 then
          return " " .. string.sub(variable.value, 1, 15) .. "... "
        end

        return " " .. variable.value
      end,
      -- position of virtual text, see `:h nvim_buf_set_extmark()`, default tries to inline the virtual text. Use 'eol' to set to end of line
      virt_text_pos = vim.fn.has 'nvim-0.10' == 1 and 'inline' or 'eol',

      -- experimental features:
      all_frames = false,     -- show virtual text for all stack frames not only current. Only works for debugpy on my machine.
      virt_lines = false,     -- show virtual lines instead of virtual text (will flicker!)
      virt_text_win_col = nil -- position the virtual text at a fixed window column (starting from the first text column) ,
      -- e.g. 80 to position at column 80, see `:h nvim_buf_set_extmark()`
    },
  }
)

---- nvim-dap-go
local nvim_jdtld_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-dap-go",
  {
    dependencies = {
      "dap",
    },
    opts = {
      -- Additional dap configurations can be added.
      -- dap_configurations accepts a list of tables where each entry
      -- represents a dap configuration. For more details do:
      -- :help dap-configuration
      dap_configurations = {
        {
          -- Must be "go" or it will be ignored by the plugin
          type = "go",
          name = "Attach remote",
          mode = "remote",
          request = "attach",
        },
      },
      -- delve configurations
      delve = {
        -- the path to the executable dlv which will be used for debugging.
        -- by default, this is the "dlv" executable on your PATH.
        path = "dlv",
        -- time to wait for delve to initialize the debug session.
        -- default to 20 seconds
        initialize_timeout_sec = 20,
        -- a string that defines the port to start delve debugger.
        -- default to string "${port}" which instructs nvim-dap
        -- to start the process in a random available port.
        -- if you set a port in your debug configuration, its value will be
        -- assigned dynamically.
        port = "${port}",
        -- additional args to pass to dlv
        args = {},
        -- the build flags that are passed to delve.
        -- defaults to empty string, but can be used to provide flags
        -- such as "-tags=unit" to make sure the test suite is
        -- compiled during debugging, for example.
        -- passing build flags using args is ineffective, as those are
        -- ignored by delve in dap mode.
        -- avaliable ui interactive function to prompt for arguments get_arguments
        build_flags = {},
        -- whether the dlv process to be created detached or not. there is
        -- an issue on delve versions < 1.24.0 for Windows where this needs to be
        -- set to false, otherwise the dlv server creation will fail.
        -- avaliable ui interactive function to prompt for build flags: get_build_flags
        detached = vim.fn.has("win32") == 0,
        -- the current working directory to run dlv from, if other than
        -- the current working directory.
        cwd = nil,
      },
      -- options related to running closest test
      tests = {
        -- enables verbosity when running the test.
        verbose = false,
      },
    }
  }
)

---- nvim-jdtls
local nvim_jdtld_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-jdtls",
  {
    lazy = true,
    ft = { "java", "java.*" },
  }
)

---- helm-ls.nvim
local helm_ls_nvim_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.helm-ls-nvim",
  {
    lazy = true,
    ft = "helm",
    opts = {
      -- https://github.com/qvalentin/helm-ls.nvim#configuration
      conceal_templates = {
        -- enable the replacement of templates with virtual text of their current values
        enabled = false, -- this might change to false in the future
      },
      indent_hints = {
        -- enable hints for indent and nindent functions
        enabled = true,
        -- show the hints only for the line the cursor is on
        only_for_current_line = false,
      },
    },
  }
)

---- haskell-tools.nvim
vim.g.haskell_tools = {
  ---@type haskell-tools.tools.Opts
  tools = {},
  ---@type haskell-tools.lsp.ClientOpts
  ---You can also configure these via `:h vim.lsp.config`,
  --- with the "haskell-tools" key.
  hls = {
    ---@param client number The LSP client ID.
    ---@param bufnr number The buffer number
    ---@param ht HaskellTools = require('haskell-tools')
    -- on_attach = function(client, bufnr, ht)
    -- end,
    settings = {
      haskell = {
        formattingProvider = "fourmolu",
        cabalFormattingProvider = "cabal-fmt",
        maxCompletions = 40,
        checkProject = true,
        checkParents = "CheckOnSave",
        sessionLoading = "singleComponent",
        plugin = {
          fourmolu = {
            config = {
              external = false,
            },
          },
        },
      },
    },
  },
  ---@type haskell-tools.dap.Opts
  dap = {},
}

local haskell_tools_nvim_nvim_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.haskell-tools-nvim",
  {}
)

---- nvim-emmet
local nvim_emmet_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-emmet",
  {
    config = function(lazy_plugin, opts)
      local nvim_emmet = require(lazy_plugin.name)
      vim.keymap.set(
        { "n", "v" },
        '<leader>xe',
        nvim_emmet.wrap_with_abbreviation
      )
    end,
  }
)

---- nvim-colorizer
local nvim_colorizer_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-colorizer",
  {
    opts = {
      {
        RGB = true,       -- #RGB hex codes
        RRGGBB = true,    -- #RRGGBB hex codes
        names = true,     -- "Name" codes like Blue
        RRGGBBAA = false, -- #RRGGBBAA hex codes
        mode = "background",
      },
    },
    config = function(lazy_plugin, opts)
      local nvim_colorizer = require(lazy_plugin.name)
      nvim_colorizer.setup(
        {
          "html",
          "css",
          "less",
          "postcss",
          "sass",
          "scss",
          "javascript",
          "typescriptreact",
          "javascriptreact",
          "markdown",
        },
        opts
      )
    end,
  }
)

---- nvim-web-devicons
local nvim_web_devicons_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.nvim-web-devicons",
  {
    opts = {
      color_icons = true,
      default = true,
    },
  }
)

---- oil.nvim 🛢️
local oil_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.oil",
  {
    dependencies = {
      "mini.nvim",
      "nvim-web-devicons",
    },
    opts = {
      -- Oil will take over directory buffers (e.g. `vim .` or `:e src/`)
      default_file_explorer = true,
      columns = {
        "permissions",
        "size",
        "mtime",
        "icon",
      },
      buf_options = {
        buflisted = false,
        bufhidden = "hide",
      },
      -- Window-local options to use for oil buffers
      win_options = {
        wrap = false,
        signcolumn = "no",
        cursorcolumn = false,
        foldcolumn = "0",
        spell = false,
        list = false,
        conceallevel = 3,
        concealcursor = "nvic",
      },
      -- Send deleted files to the trash instead of permanently deleting them (:help oil-trash)
      delete_to_trash = false,
      -- Skip the confirmation popup for simple operations (:help oil.skip_confirm_for_simple_edits)
      skip_confirm_for_simple_edits = false,
      -- Selecting a new/moved/renamed file or directory will prompt you to save changes first
      -- (:help prompt_save_on_select_new_entry)
      prompt_save_on_select_new_entry = false,
      -- Oil will automatically delete hidden buffers after this delay
      -- You can set the delay to false to disable cleanup entirely
      -- Note that the cleanup process only starts when none of the oil buffers are currently displayed
      cleanup_delay_ms = 2000,
      lsp_file_methods = {
        -- Enable or disable LSP file operations
        enabled = true,
        -- Time to wait for LSP file operations to complete before skipping
        timeout_ms = 1000,
        -- Set to true to autosave buffers that are updated with LSP willRenameFiles
        -- Set to "unmodified" to only save unmodified buffers
        autosave_changes = true,
      },
      -- Constrain the cursor to the editable parts of the oil buffer
      -- Set to `false` to disable, or "name" to keep it on the file names
      constrain_cursor = "editable",
      -- Set to true to watch the filesystem for changes and reload oil
      watch_for_changes = true,
      -- Keymaps in oil buffer. Can be any value that `vim.keymap.set` accepts OR a table of keymap
      -- options with a `callback` (e.g. { callback = function() ... end, desc = "", mode = "n" })
      -- Additionally, if it is a string that matches "actions.<name>",
      -- it will use the mapping at require("oil.actions").<name>
      -- Set to `false` to remove a keymap
      -- See :help oil-actions for a list of all available actions
      keymaps = {
        ["g?"] = { "actions.show_help", mode = "n" },
        ["<CR>"] = "actions.select",
        ["<C-s>"] = { "actions.select", opts = { vertical = true } },
        ["<C-h>"] = { "actions.select", opts = { horizontal = true } },
        ["<C-t>"] = { "actions.select", opts = { tab = true } },
        ["<C-p>"] = "actions.preview",
        ["<C-c>"] = { "actions.close", mode = "n" },
        ["<C-l>"] = "actions.refresh",
        ["-"] = { "actions.parent", mode = "n" },
        ["_"] = { "actions.open_cwd", mode = "n" },
        ["`"] = { "actions.cd", mode = "n" },
        ["~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
        ["gs"] = { "actions.change_sort", mode = "n" },
        ["gx"] = "actions.open_external",
        ["g."] = { "actions.toggle_hidden", mode = "n" },
        ["g\\"] = { "actions.toggle_trash", mode = "n" },
      },
      view_options = {
        -- Show hidden files and directories
        show_hidden = true,
        is_always_hidden = function(name, bufnr)
          local m = name:match("^%.%.$")
          return m
        end,
        is_hidden_file = function(name, bufnr)
          local m = name:match("^%.")
          return m ~= nil
        end,
        -- Sorting config
        natural_order = "fast",
        case_insensitive = false,
      },
    },
    config = function(lazy_plugin, opts)
      local oil = require(lazy_plugin.name)
      oil.setup(opts)

      -- Keybindings to open oil
      vim.keymap.set(
        "n",
        "<leader><leader>oo",
        ":Oil<CR>",
        { desc = "Oil for the current buffer", noremap = true, silent = true }
      )
      vim.keymap.set(
        "n",
        "<leader><leader>of",
        ":Oil --float<CR>",
        { desc = "Oil (float) for the current buffer", noremap = true, silent = true }
      )
    end
  }
)

----- oil-git.nvim
local oil_git_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.oil-git",
  {
    dependencies = {
      "oil"
    },
    opts = {},
  }
)

----- oil-lps-diagnostics.nvim
local oil_lsp_diagnostics_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.oil-lsp-diagnostics",
  {
    dependencies = {
      "oil"
    },
    opts = {},
  }
)

----- Otree.nvim
local otree_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.otree",
  {
    dependencies = {
      "oil",
      "mini.nvim",
      "nvim-web-devicons",
    },
    opts = {
      win_size = 30,
      open_on_startup = false,
      hijack_netrw = false,
      show_hidden = true,
      show_ignore = true,
      cursorline = true,
      focus_on_enter = false,
      open_on_left = true,
      git_signs = true,
      lsp_signs = true,
      oil = "float",
      ignore_patterns = {},
      keymaps = {
        ["<CR>"] = "actions.select",
        ["l"] = "actions.select",
        ["h"] = "actions.close_dir",
        ["<Esc>"] = "actions.close_win",
        ["<C-h>"] = "actions.goto_parent",
        ["<C-l>"] = "actions.goto_dir",
        ["<M-h>"] = "actions.goto_home_dir",
        ["cd"] = "actions.change_home_dir",
        ["L"] = "actions.open_dirs",
        ["H"] = "actions.close_dirs",
        ["o"] = "actions.oil_dir",
        ["O"] = "actions.oil_into_dir",
        ["t"] = "actions.open_tab",
        ["v"] = "actions.open_vsplit",
        ["s"] = "actions.open_split",
        ["."] = "actions.toggle_hidden",
        ["i"] = "actions.toggle_ignore",
        ["r"] = "actions.refresh",
        ["f"] = "actions.focus_file",
        ["?"] = "actions.open_help",
      },
      tree = {
        space_after_icon = " ",
        space_after_connector = " ",
        connector_space = " ",
        connector_last = "└",
        connector_middle = "├",
        vertical_line = "│",
      },
      icons = {
        title = " ",
        default_file = "",
        default_directory = "",
        empty_dir = "",
        trash = " ",
        keymap = "⌨ ",
        oil = " ",
      },
      float = {
        center = true,
        width_ratio = 0.4,
        height_ratio = 0.7,
        padding = 2,
        cursorline = true,
        border = "rounded",
      },
    },
    config = function(lazy_plugin, opts)
      local otree = require(lazy_plugin.name)
      otree.setup(opts)

      -- Keybindings
      vim.keymap.set(
        "n",
        "<leader>tt",
        ":Otree<CR>",
        { desc = "Toggle Otree", noremap = true, silent = true }
      )
      vim.keymap.set(
        "n",
        "<leader>tf",
        ":OtreeFocus<CR>",
        { desc = "Focus file in Otree", noremap = true, silent = true }
      )
    end
  }
)

---- telescope-fzf-native.nvim
local telescope_fzf_native_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.telescope-fzf-native",
  {}
)

---- telescope-directory.nvim
local telescope_directory_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.telescope-directory",
  {
    -- Configured later as a part of telescope
  }
)

---- telescope
local telescope_lazy_spec = bpu:declare_lazy_spec(
  "config.infra.plugins.telescope",
  {
    dependencies = {
      -- Telescope deps
      "plenary.nvim",
      "nvim-web-devicons",
      "nvim-treesitter",

      -- Telescope extensions
      "telescope-fzf-native.nvim",
      "telescope-directory",

      -- Extension dependencies
      --- telescope-directory
      "oil",
    },
    opts = {
      pickers = {
      },
      extensions = {
        fzf = {
          fuzzy = true,
          override_generic_sorter = true,
          override_file_sorter = true,
          case_mode = "smart_case",
        },
        directory = {
          finder_cmd = nil, -- autodetect. Will use `fd`, if present.
          features = {
            {
              name = "oil",
              callback = function(dirs, feature_opts)
                -- Open only the first selected dir in oil
                require("oil").open(dirs[1])
              end
            },
            {
              name = "oil-float",
              callback = function(dirs, feature_opts)
                -- Open only the first selected dir in oil
                require("oil").open_float(dirs[1])
              end
            }
          },
        },
      },
    },
    config = function(lazy_plugin, opts)
      -- Call the original plugin's setup code
      local telescope = require(lazy_plugin.name)
      local t_actions = require("telescope.actions")

      local telescope_dependent_opts = {
        defaults = {
          mappings = {
            -- Default mappings: https://github.com/nvim-telescope/telescope.nvim?tab=readme-ov-file#default-mappings
            i = {
              ["<C-f>"] = t_actions.results_scrolling_down,
              ["<C-b>"] = t_actions.results_scrolling_up,
              ["<C-j>"] = t_actions.preview_scrolling_left,
            },
            n = {
              ["<C-f>"] = t_actions.results_scrolling_down,
              ["<C-b>"] = t_actions.results_scrolling_up,
              ["<C-j>"] = t_actions.preview_scrolling_left,
            },
          },
        },
      }
      local telescope_final_opts = vim.tbl_deep_extend("force", telescope_dependent_opts, opts)
      telescope.setup(telescope_final_opts)

      -- Load extensions
      local telescope_extensions_to_load = {
        "fzf",
        "directory",
      }
      for _, e in ipairs(telescope_extensions_to_load) do
        telescope.load_extension(e)
      end

      local telescope_directory = require("telescope-directory")

      -- Configure keybindings
      local builtin = require("telescope.builtin")
      -- File search
      vim.keymap.set("n", "<leader>ff", builtin.find_files,
        { desc = "Telescope find files", noremap = true, silent = true })
      vim.keymap.set("n", "<leader>fj", builtin.git_files,
        { desc = "Telescope find git files", noremap = true, silent = true })

      -- String search in files
      vim.keymap.set("n", "<leader>fl", builtin.live_grep,
        { desc = "Telescope live grep", noremap = true, silent = true })
      vim.keymap.set("n", "<leader>fgs", builtin.grep_string,
        { desc = "Telescope string grep", noremap = true, silent = true })

      -- Filesystem search
      vim.keymap.set(
        "n",
        "<leader>oo",
        function() telescope_directory.directory({ feature = "oil" }) end,
        { desc = "Telescope oil 🛢️", noremap = true, silent = true }
      )
      vim.keymap.set(
        "n",
        "<leader>of",
        function() telescope_directory.directory({ feature = "oil-float" }) end,
        { desc = "Telescope oil 🛢️ (float)", noremap = true, silent = true }
      )

      -- nvim objects search
      vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers", noremap = true, silent = true })
      vim.keymap.set("n", "<leader>hc", builtin.command_history,
        { desc = "Telescope command history", noremap = true, silent = true })
      vim.keymap.set("n", "<leader>hs", builtin.search_history,
        { desc = "Telescope search history", noremap = true, silent = true })
      vim.keymap.set("n", "<leader>rr", builtin.registers,
        { desc = "Telescope registers", noremap = true, silent = true })
      vim.keymap.set("n", "<leader>ss", builtin.spell_suggest,
        { desc = "Telescope spell suggest", noremap = true, silent = true })
      vim.keymap.set("n", "<leader>grr", builtin.lsp_references,
        { desc = "Telescope LSP references", noremap = true, silent = true })
      vim.keymap.set("n", "<leader>cd", builtin.diagnostics,
        { desc = "Telescope diagnostics", noremap = true, silent = true })
      vim.keymap.set("n", "<leader>:", builtin.commands,
        { desc = "Telescope all commands", noremap = true, silent = true })
    end,
  }
)

--- Initialize lazy.nvim plugin manager
local lazy_plugin_infra = require("config.infra.lazy")
lazy_plugin_infra.init()
lazy_plugin_infra.setup_plugins({
  -- All options: https://lazy.folke.io/configuration
  spec = bpu.final_lazy_spec,
  install = {
    missing = true,
  },
  rocks = {
    enabled = true,
  },
  checker = {
    -- Enable autoupdate for plugins
    enabled = true,
    notify = false,
  },
})

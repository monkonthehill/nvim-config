--------------------------------------------------
-- LEADER
--------------------------------------------------
vim.g.mapleader = " "
vim.g.maplocalleader = " "

--------------------------------------------------
-- BASIC SETTINGS
--------------------------------------------------
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.updatetime = 50
vim.opt.timeoutlen = 300
vim.opt.cursorline = true
vim.opt.wrap = false
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
vim.opt.splitright = true
vim.opt.splitbelow = true

--------------------------------------------------
-- BOOTSTRAP LAZY
--------------------------------------------------
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    ------------------------------------------------
    -- 🎨 DASHBOARD
    ------------------------------------------------
    {
        "goolord/alpha-nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            local alpha = require("alpha")
            local dashboard = require("alpha.themes.dashboard")

            dashboard.section.header.val = {
                "    ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⠤⠶⠖⠒⠒⠶⠤⣄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀    ",
                "    ⠀⠀⠀⠀⠀⠀⠀⢀⡴⠞⠉⠁⠀⠀⠀⠀⠀⠀⠀⠉⠳⢦⡀⠀⠀⠀⠀⠀⠀⠀    ",
                "    ⠀⠀⠀⠀⠀⠀⣰⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢷⡀⠀⠀⠀⠀⠀    ",
                "    ⠀⠀⠀⠀⠀⣰⠏⠀⠀⠀⣀⣤⣶⣶⣶⣦⣤⣀⠀⠀⠀⠀⠀⠘⢷⡀⠀⠀⠀⠀    ",
                "    ⠀⠀⠀⠀⢠⡏⠀⠀⢠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣷⣄⠀⠀⠀⠀⠘⣧⠀⠀⠀⠀    ",
                "    ⠀⠀⠀⠀⣾⠁⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⠀⠀⠀⠀⠈⣷⠀⠀⠀    ",
                "    ⠀⠀⠀⢠⡏⠀⠀⠀⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡄⠀⠀⠀⠀⢹⡄⠀⠀    ",
                "    ⠀⠀⠀⢸⡇⠀⠀⠀⠈⠻⢿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠋⠀⠀⠀⠀⠀⢸⡇⠀⠀    ",
                "    ⠀⠀⠀⠘⣧⠀⠀⠀⠀⠀⠀⠉⠉⠉⠉⠉⠉⠀⠀⠀⠀⠀⠀⠀⠀⣰⠟⠀⠀⠀    ",
                "    ⠀⠀⠀⠀⠹⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡼⠃⠀⠀⠀⠀    ",
                "    ⠀⠀⠀⠀⠀⠈⠳⣤⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣤⠞⠁⠀⠀⠀⠀⠀    ",
                "    ⠀⠀⠀⠀⠀⠀⠀⠀⠉⠛⠲⠤⠤⠤⠤⠤⠤⠴⠒⠛⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀    ",
                "                           v" ..
                vim.version().major .. "." .. vim.version().minor .. "." .. vim.version().patch .. "  ",
            }

            dashboard.section.buttons.val = {
                dashboard.button("f", "  Find File", ":Telescope find_files <CR>"),
                dashboard.button("r", "  Recent Files", ":Telescope oldfiles <CR>"),
                dashboard.button("g", "  Find Text", ":Telescope live_grep <CR>"),
                dashboard.button("c", "  Config", ":e $MYVIMRC <CR>"),
                dashboard.button("q", "  Quit", ":qa<CR>"),
            }

            dashboard.section.footer.val = function()
                local stats = require("lazy").stats()
                local plugins = stats.count
                local datetime = os.date("%Y-%m-%d %H:%M")
                return "    " .. plugins .. " plugins  •    " .. datetime .. "  "
            end

            alpha.setup(dashboard.opts)
        end,
    },

    ------------------------------------------------
    -- 🎨 APPEARANCE
    ------------------------------------------------
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = { style = "night" },
    },

    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("lualine").setup({
                options = {
                    theme = "tokyonight",
                    section_separators = { left = "", right = "" },
                    component_separators = { left = "", right = "" },
                },
                sections = {
                    lualine_a = { "mode" },
                    lualine_b = { "branch", "diff", "diagnostics" },
                    lualine_c = { { "filename", path = 1 } },
                    lualine_x = { "filetype" },
                    lualine_y = { "progress" },
                    lualine_z = { "location" },
                },
            })
        end,
    },

    {
        "akinsho/bufferline.nvim",
        version = "*",
        dependencies = "nvim-tree/nvim-web-devicons",
        config = function()
            require("bufferline").setup({
                options = {
                    diagnostics = "nvim_lsp",
                    separator_style = "slant",
                    show_buffer_close_icons = false,
                    show_close_icon = false,
                    color_icons = true,
                },
            })
        end,
    },

    {
        "nvim-tree/nvim-tree.lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("nvim-tree").setup({
                sync_root_with_cwd = true,
                respect_buf_cwd = true,
                view = { width = 30, side = "left" },
                renderer = {
                    icons = {
                        glyphs = {
                            folder = { arrow_closed = "", arrow_open = "" },
                        },
                    },
                },
                actions = { open_file = { quit_on_open = true } },
            })
            vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "File explorer" })
        end,
    },

    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        config = function()
            require("ibl").setup({
                indent = { char = "│" },
                scope = { enabled = true, show_start = false },
            })
        end,
    },

    {
        "folke/noice.nvim",
        event = "VeryLazy",
        dependencies = {
            "MunifTanjim/nui.nvim",
            "rcarriga/nvim-notify",
        },
        config = function()
            require("noice").setup({
                lsp = { override = { ["vim.lsp.util.convert_input_to_markdown_lines"] = true } },
                presets = { bottom_search = true, command_palette = true },
            })
        end,
    },

    {
        "rcarriga/nvim-notify",
        config = function()
            require("notify").setup({ background_colour = "#1a1b26", timeout = 2000 })
            vim.notify = require("notify")
        end,
    },

    ------------------------------------------------
    -- 🚀 PRODUCTIVITY
    ------------------------------------------------
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        config = function()
            local wk = require("which-key")
            wk.setup({ preset = "modern" })
            wk.add({
                { "<leader>b", group = "󰓩 Buffer" },
                { "<leader>c", group = "󰅩 Code" },
                { "<leader>d", group = " Debug" },
                { "<leader>f", group = " Find" },
                { "<leader>g", group = " Git" },
                { "<leader>r", group = " Run" },
                { "<leader>s", group = "󰆓 Session" },
                { "<leader>t", group = "󰊖 Terminal" },
                { "<leader>h", group = "󰛢 Harpoon" },
            })
        end,
    },

    {
        "ThePrimeagen/harpoon",
        branch = "harpoon2",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            local harpoon = require("harpoon")
            harpoon:setup()

            vim.keymap.set("n", "<leader>ha", function() harpoon:list():add() end, { desc = "Add to Harpoon" })
            vim.keymap.set("n", "<leader>hh", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end,
                { desc = "Harpoon Menu" })
            vim.keymap.set("n", "<leader>h1", function() harpoon:list():select(1) end, { desc = "Harpoon 1" })
            vim.keymap.set("n", "<leader>h2", function() harpoon:list():select(2) end, { desc = "Harpoon 2" })
            vim.keymap.set("n", "<leader>h3", function() harpoon:list():select(3) end, { desc = "Harpoon 3" })
            vim.keymap.set("n", "<leader>h4", function() harpoon:list():select(4) end, { desc = "Harpoon 4" })
            vim.keymap.set("n", "<C-S-P>", function() harpoon:list():prev() end, { desc = "Harpoon Prev" })
            vim.keymap.set("n", "<C-S-N>", function() harpoon:list():next() end, { desc = "Harpoon Next" })
        end,
    },

    {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-telescope/telescope-fzf-native.nvim",
            build = "make",
            cond = function() return vim.fn.executable("make") == 1 end,
        },
        config = function()
            local builtin = require("telescope.builtin")
            local telescope = require("telescope")

            telescope.setup({
                defaults = {
                    layout_strategy = "horizontal",
                    layout_config = { horizontal = { preview_width = 0.5 } },
                    file_ignore_patterns = { "node_modules", ".git", "build", "dist" },
                    prompt_prefix = "   ",
                    selection_caret = "  ",
                    path_display = { "smart" },
                },
                extensions = { fzf = { fuzzy = true, override_generic_sorter = true } },
            })

            pcall(telescope.load_extension, "fzf")

            vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Files" })
            vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Grep" })
            vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })
            vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help" })
            vim.keymap.set("n", "<leader>fk", builtin.keymaps, { desc = "Keymaps" })
            vim.keymap.set("n", "<leader>fc", builtin.git_files, { desc = "Git files" })
            vim.keymap.set("n", "<leader>fs", builtin.grep_string, { desc = "Grep word" })
        end,
    },

    {
        "akinsho/toggleterm.nvim",
        version = "*",
        config = function()
            require("toggleterm").setup({
                size = 15,
                open_mapping = [[<leader>tt]],
                direction = "horizontal",
            })
            vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], { desc = "Exit terminal" })
        end,
    },

    {
        "folke/persistence.nvim",
        event = "BufReadPre",
        config = function()
            require("persistence").setup()
            vim.keymap.set("n", "<leader>sl", function() require("persistence").load() end, { desc = "Load session" })
            vim.keymap.set("n", "<leader>ss", function() require("persistence").stop() end, { desc = "Stop session" })
        end,
    },

    {
        "numToStr/Comment.nvim",
        config = function()
            require("Comment").setup()
        end,
    },

    {
        "windwp/nvim-autopairs",
        config = function()
            require("nvim-autopairs").setup()
        end,
    },

    {
        "lewis6991/gitsigns.nvim",
        config = function()
            require("gitsigns").setup({
                signs = {
                    add = { text = "┃" },
                    change = { text = "┃" },
                    delete = { text = "" },
                },
            })
            vim.keymap.set("n", "<leader>gb", ":Gitsigns blame_line<CR>", { desc = "Blame line" })
            vim.keymap.set("n", "<leader>gp", ":Gitsigns preview_hunk<CR>", { desc = "Preview hunk" })
        end,
    },

    {
        "kdheepak/lazygit.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            vim.keymap.set("n", "<leader>gg", "<cmd>LazyGit<CR>", { desc = "LazyGit" })
        end,
    },

    -----------------------------------------------
    -- 🔧 LSP & MASON
    -----------------------------------------------
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end,
    },

        {
            "williamboman/mason-lspconfig.nvim",
            dependencies = { "williamboman/mason.nvim" },
            config = function()
                require("mason-lspconfig").setup({
                    ensure_installed = {
                        "clangd",  -- C/C++
                        "pyright", -- Python
                        "lua_ls",  -- Lua (for config)
                    },
                    automatic_installation = true,
                })
            end,
        },

    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
        },
        config = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- Check if using Neovim 0.11+ with new API
            if vim.lsp and vim.lsp.config then
                -- Modern API (Neovim 0.11+)

                -- C/C++
                vim.lsp.config.clangd = {
                    cmd = { "clangd", "--background-index", "--inlay-hints=true"},
                    capabilities = capabilities,
                    filetypes = { "c", "cpp" },
                    root_markers = { ".clangd", "compile_commands.json", ".git" },
                }

                -- Python
                vim.lsp.config.pyright = {
                    cmd = { "pyright-langserver", "--stdio" },
                    capabilities = capabilities,
                    filetypes = { "python" },
                    root_markers = { "pyproject.toml", "setup.py", "requirements.txt", ".git" },
                    settings = {
                        python = {
                            analysis = {
                                typeCheckingMode = "basic",
                                autoSearchPaths = true,
                                useLibraryCodeForTypes = true,
                            },
                        },
                    },
                }

                -- Lua
                vim.lsp.config.lua_ls = {
                    cmd = { "lua-language-server" },
                    capabilities = capabilities,
                    filetypes = { "lua" },
                    root_markers = { ".luarc.json", ".luarc.jsonc", ".git" },
                    settings = {
                        Lua = {
                            runtime = { version = "LuaJIT" },
                            diagnostics = { globals = { "vim" } },
                            workspace = {
                                library = vim.api.nvim_get_runtime_file("", true),
                                checkThirdParty = false,
                            },
                            telemetry = { enable = false },
                        },
                    },
                }

                -- Enable all configured servers
                vim.lsp.enable({ "clangd", "pyright", "lua_ls" })
            else
                -- Fallback to old API for older Neovim versions
                local lspconfig = require("lspconfig")

                lspconfig.clangd.setup({
                    capabilities = capabilities,
                    cmd = { "clangd", "--background-index" },
                })

                lspconfig.pyright.setup({
                    capabilities = capabilities,
                    settings = {
                        python = {
                            analysis = {
                                typeCheckingMode = "basic",
                                autoSearchPaths = true,
                                useLibraryCodeForTypes = true,
                            },
                        },
                    },
                })

                lspconfig.lua_ls.setup({
                    capabilities = capabilities,
                    settings = {
                        Lua = {
                            runtime = { version = "LuaJIT" },
                            diagnostics = { globals = { "vim" } },
                            workspace = {
                                library = vim.api.nvim_get_runtime_file("", true),
                                checkThirdParty = false,
                            },
                            telemetry = { enable = false },
                        },
                    },
                })
            end

            -- Global keymaps (these work with both APIs)
            vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
            vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
            vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "References" })
            vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { desc = "Implementation" })
            vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover" })
            vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename" })
            vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
            vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
            vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
        end,
    },
    ------------------------------------------------
    -- 🔌 AUTOCOMPLETE
    ------------------------------------------------
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-buffer",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")

            cmp.setup({
                snippet = { expand = function(args) luasnip.lsp_expand(args.body) end },
                mapping = cmp.mapping.preset.insert({
                    ["<CR>"] = cmp.mapping.confirm({ select = true }),
                    ["<Tab>"] = cmp.mapping.select_next_item(),
                    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
                    ["<C-Space>"] = cmp.mapping.complete(),
                }),
                sources = {
                    { name = "nvim_lsp" },
                    { name = "path" },
                    { name = "buffer" },
                    { name = "luasnip" },
                },
            })
        end,
    },

    ------------------------------------------------
    -- 🐛 DEBUGGING (Working with codelldb)
    ------------------------------------------------
    {
        "mfussenegger/nvim-dap",
        config = function()
            local dap = require("dap")

            -- Find codelldb from mason
            local mason_path = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/adapter/codelldb"

            dap.adapters.codelldb = {
                type = "executable",
                command = mason_path,
                name = "codelldb",
            }

            dap.configurations.cpp = {
                {
                    name = "Launch",
                    type = "codelldb",
                    request = "launch",
                    program = function()
                        return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
                    end,
                    cwd = "${workspaceFolder}",
                    stopOnEntry = false,
                    args = {},
                },
            }
            dap.configurations.c = dap.configurations.cpp

            dap.configurations.python = {
                {
                    type = "python",
                    request = "launch",
                    name = "Launch",
                    program = "${file}",
                    pythonPath = function() return "python3" end,
                },
            }
        end,
    },

    {
        "rcarriga/nvim-dap-ui",
        dependencies = {
            "mfussenegger/nvim-dap",
            "nvim-neotest/nvim-nio",
        },
        config = function()
            local dapui = require("dapui")
            dapui.setup()

            -- Auto open/close
            local dap = require("dap")
            dap.listeners.after.event_initialized["dapui"] = function() dapui.open() end
            dap.listeners.before.event_terminated["dapui"] = function() dapui.close() end
            dap.listeners.before.event_exited["dapui"] = function() dapui.close() end
        end,
    },

    -----------------------------------------------
    -- 🌲 TREESITTER
    -----------------------------------------------
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        lazy = false,
        version = "*",
        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = { "c", "cpp", "lua" },
                highlight = { enable = true },
            })
        end,
    },
    ------------------------------------------------
    -- 🎯 CODE FORMATTING (Optional but nice)
    ------------------------------------------------
    {
        "stevearc/conform.nvim",
        config = function()
            require("conform").setup({
                formatters_by_ft = {
                    c = { "clang-format" },
                    cpp = { "clang-format" },
                    python = { "black" },
                    lua = { "stylua" },
                },
                format_on_save = { timeout_ms = 500, lsp_fallback = true },
            })
        end,
    },
})

--------------------------------------------------
-- 🎨 COLORS
--------------------------------------------------
vim.cmd.colorscheme("tokyonight-night")

--------------------------------------------------
-- 🎯 CUSTOM KEYMAPS
--------------------------------------------------

-- Better navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Window left" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Window down" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Window up" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Buffer navigation
vim.keymap.set("n", "<S-l>", ":bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<S-h>", ":bprevious<CR>", { desc = "Prev buffer" })
vim.keymap.set("n", "<leader>bd", ":bdelete<CR>", { desc = "Delete buffer" })

-- Save
vim.keymap.set({ "n", "i" }, "<C-s>", "<cmd>w<CR><esc>", { desc = "Save file" })

-- Quit
vim.keymap.set("n", "<leader>q", ":q<CR>", { desc = "Quit window" })
vim.keymap.set("n", "<leader>Q", ":q!<CR>", { desc = "Force quit" })
vim.keymap.set("n", "<leader>qa", ":qa<CR>", { desc = "Quit all" })
vim.keymap.set("n", "<leader>QA", ":qa!<CR>", { desc = "Force quit all" })

-- Run current file
vim.keymap.set("n", "<leader>rr", function()
    vim.cmd("w")
    local file = vim.fn.expand("%")
    local ext = vim.fn.expand("%:e")

    if ext == "cpp" or ext == "cc" or ext == "c" then
        local out = vim.fn.tempname()
        vim.cmd("split | terminal g++ -std=c++17 " .. file .. " -o " .. out .. " && " .. out)
    elseif ext == "py" then
        vim.cmd("split | terminal python3 " .. file)
    elseif ext == "lua" then
        vim.cmd("split | terminal lua " .. file)
    end
end, { desc = "Run file" })

-- Compile and Debug
vim.keymap.set("n", "<leader>rd", function()
    vim.cmd("w")
    local file = vim.fn.expand("%")
    local ext = vim.fn.expand("%:e")

    if ext == "cpp" or ext == "cc" or ext == "c" then
        local exe = vim.fn.tempname()
        local cmd = "g++ -std=c++17 -g " .. file .. " -o " .. exe
        if os.execute(cmd) == 0 then
            require("dap").run({
                type = "codelldb",
                request = "launch",
                name = "Debug",
                program = exe,
                cwd = "${workspaceFolder}",
                stopOnEntry = false,
            })
        end
    elseif ext == "py" then
        require("dap").run({
            type = "python",
            request = "launch",
            name = "Debug",
            program = file,
        })
    end
end, { desc = "Debug file" })

-- Debug keymaps
vim.keymap.set("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { desc = "Toggle breakpoint" })
vim.keymap.set("n", "<leader>dc", function() require("dap").continue() end, { desc = "Continue" })
vim.keymap.set("n", "<leader>do", function() require("dap").step_over() end, { desc = "Step over" })
vim.keymap.set("n", "<leader>di", function() require("dap").step_into() end, { desc = "Step into" })
vim.keymap.set("n", "<leader>dO", function() require("dap").step_out() end, { desc = "Step out" })
vim.keymap.set("n", "<leader>dr", function() require("dap").repl.open() end, { desc = "Open REPL" })
vim.keymap.set("n", "<leader>du", function() require("dapui").toggle() end, { desc = "Toggle UI" })

-- Quick fix for common DSA needs
vim.keymap.set("n", "<leader>ct", function()
    local template = {
        "#include <bits/stdc++.h>",
        "using namespace std;",
        "",
        "int main() {",
        "    ios_base::sync_with_stdio(false);",
        "    cin.tie(NULL);",
        "    ",
        "    ",
        "    return 0;",
        "}",
    }
    vim.api.nvim_buf_set_lines(0, 0, -1, false, template)
    vim.api.nvim_win_set_cursor(0, { 8, 4 })
end, { desc = "DSA template" })

-- Toggle diagnostics
vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Diagnostics" })

-- Better indentation
vim.keymap.set("v", "<", "<gv", { desc = "Indent left" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right" })

--------------------------------------------------
-- 📋 DIAGNOSTICS
--------------------------------------------------
vim.diagnostic.config({
    virtual_text = false,
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    float = { border = "rounded", source = true },
})
--inlay hints
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        if vim.lsp.inlay_hint then
            vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
        end
    end,
})

--------------------------------------------------
-- 🎯 WHICH-KEY FINAL
--------------------------------------------------
local wk = require("which-key")
wk.add({
    { "<leader>b",  group = "Buffer" },
    { "<leader>bn", desc = "Next buffer" },
    { "<leader>bp", desc = "Prev buffer" },
    { "<leader>bd", desc = "Delete buffer" },

    { "<leader>c",  group = "Code" },
    { "<leader>ct", desc = "DSA template" },
    { "<leader>cd", desc = "Diagnostics" },
    { "<leader>ca", desc = "Code action" },
    { "<leader>rn", desc = "Rename" },

    { "<leader>d",  group = "Debug" },
    { "<leader>db", desc = "Breakpoint" },
    { "<leader>dc", desc = "Continue" },
    { "<leader>do", desc = "Step over" },
    { "<leader>di", desc = "Step into" },
    { "<leader>dO", desc = "Step out" },
    { "<leader>dr", desc = "REPL" },
    { "<leader>du", desc = "Toggle UI" },

    { "<leader>f",  group = "Find" },
    { "<leader>ff", desc = "Files" },
    { "<leader>fg", desc = "Grep" },
    { "<leader>fb", desc = "Buffers" },
    { "<leader>fh", desc = "Help" },
    { "<leader>fk", desc = "Keymaps" },
    { "<leader>fs", desc = "Grep word" },
    { "<leader>fc", desc = "Git files" },

    { "<leader>g",  group = "Git" },
    { "<leader>gg", desc = "LazyGit" },
    { "<leader>gb", desc = "Blame line" },
    { "<leader>gp", desc = "Preview hunk" },

    { "<leader>h",  group = "Harpoon" },
    { "<leader>ha", desc = "Add" },
    { "<leader>hh", desc = "Menu" },
    { "<leader>h1", desc = "Slot 1" },
    { "<leader>h2", desc = "Slot 2" },
    { "<leader>h3", desc = "Slot 3" },
    { "<leader>h4", desc = "Slot 4" },

    { "<leader>r",  group = "Run" },
    { "<leader>rr", desc = "Run file" },
    { "<leader>rd", desc = "Debug file" },

    { "<leader>s",  group = "Session" },
    { "<leader>sl", desc = "Load" },
    { "<leader>ss", desc = "Stop" },

    { "<leader>t",  group = "Terminal" },
    { "<leader>tt", desc = "Toggle" },

    { "<leader>q",  desc = "Quit" },
    { "<leader>Q",  desc = "Force quit" },
    { "<leader>qa", desc = "Quit all" },
    { "<leader>QA", desc = "Force quit all" },
    { "<leader>e",  desc = "Explorer" },

    { "gd",         desc = "Definition" },
    { "gr",         desc = "References" },
    { "gi",         desc = "Implementation" },
    { "K",          desc = "Hover" },
    { "[d",         desc = "Prev diagnostic" },
    { "]d",         desc = "Next diagnostic" },
})

print("✅ Neovim ready for DSA and projects!")

local vim = vim

-- colorscheme
local globl = vim.g

local keymap = vim.keymap
globl.sonokai_enable_italic = true

return {
    -- Colorschemes
    {
        { "Shatur/neovim-ayu", event = { "VeryLazy" } },
        { "ellisonleao/gruvbox.nvim", event = { "VeryLazy" } },
        { "folke/tokyonight.nvim", event = { "VeryLazy" } },
        { "catppuccin/nvim", name = "catppuccin", event = { "VeryLazy" } },
        {
            "EdenEast/nightfox.nvim",
            priority = 1000,
            init = function()
                keymap.set("n", "<leader>DD", ":colorscheme tokyonight-night<CR>")
                keymap.set("n", "<leader>LL", ":colorscheme tokyonight-day<CR>")

                -- Follow the terminal's light/dark mode. Neovim sets
                -- 'background' from the terminal background color (OSC 11) at
                -- startup; map it to the matching colorscheme.
                local function apply_background()
                    vim.cmd("colorscheme " .. (vim.o.background == "light" and "tokyonight-day" or "tokyonight-night"))
                end

                local group = vim.api.nvim_create_augroup("NairoVimTerminalTheme", { clear = true })
                vim.api.nvim_create_autocmd("OptionSet", {
                    group = group,
                    pattern = "background",
                    callback = apply_background,
                })

                -- Windows Terminal doesn't send DECSET 2031 theme-change
                -- notifications, so re-query the background color (OSC 11)
                -- whenever the window regains focus.
                if vim.env.WT_SESSION ~= nil then
                    vim.api.nvim_create_autocmd("FocusGained", {
                        group = group,
                        callback = function()
                            vim.api.nvim_ui_send("\027]11;?\007")
                        end,
                    })
                end

                apply_background()
                -- vim.cmd("colorscheme gruvbox")
            end,
        },
    },

    -- Editing Enhancements
    {
        { "sindrets/diffview.nvim" },
        { "mattn/emmet-vim", event = { "BufReadPre", "BufNewFile" } },
        { "unblevable/quick-scope" },
        { "junegunn/vim-peekaboo" },
        { "windwp/nvim-ts-autotag", event = { "BufReadPre", "BufNewFile" } },
        { "tpope/vim-surround", event = { "BufReadPre", "BufNewFile" } },
        { "vim-scripts/ReplaceWithRegister", event = { "BufReadPre", "BufNewFile" } },
        { "machakann/vim-highlightedyank", event = { "VeryLazy" } },
    },

    -- UI/UX
    {
        {
            "folke/which-key.nvim",
            event = "VeryLazy",
            opts = {
                delay = 850,
                win = {
                    border = "rounded",
                },
            },
        },
    },

    -- Search/Replace
    -- Search and replace functionality provided by scooter terminal (keybinding: <leader>s)

    -- Markdown
    {
        {
            "iamcco/markdown-preview.nvim",
            cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
            ft = { "markdown" },
            build = function(plugin)
                local app_dir = plugin.dir .. "/app"
                if vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1 then
                    local bin_dir = app_dir .. "/bin"
                    vim.fn.mkdir(bin_dir, "p")
                    local zip = bin_dir .. "/markdown-preview-win.zip"
                    vim.system({
                        "curl",
                        "-sL",
                        "-o",
                        zip,
                        "https://github.com/iamcco/markdown-preview.nvim/releases/latest/download/markdown-preview-win.zip",
                    }):wait()
                    vim.system({
                        "powershell",
                        "-NoProfile",
                        "-Command",
                        "Expand-Archive -Path '" .. zip .. "' -DestinationPath '" .. bin_dir .. "' -Force",
                    }):wait()
                    os.remove(zip)
                else
                    vim.system({ "bash", "install.sh" }, { cwd = app_dir }):wait()
                end
            end,
            init = function()
                vim.g.mkdp_echo_preview_url = 1
            end,
        },
        {
            -- Make sure to set this up properly if you have lazy=true
            "MeanderingProgrammer/render-markdown.nvim",
            opts = {
                file_types = {
                    "markdown",
                    "opencode_terminal",
                    "opencode_output",
                    "opencode",
                },
                code = {
                    sign = false,
                    language_border = "",
                },
            },
            ft = { "markdown" },
        },
    },

    -- Other utility plugins
    -- Terminal functionality provided by Snacks.nvim
}

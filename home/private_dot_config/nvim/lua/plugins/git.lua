return {
    {
        -- git ui for neovim
        -- https://github.com/NeogitOrg/neogit
        "NeogitOrg/neogit",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-telescope/telescope.nvim",
            "sindrets/diffview.nvim",
        },
        cmd = {
            "Neogit"
        },
        keys = {
            { "<leader>g", ":Neogit<cr>", desc = "neogit" },
        },
        opts = {
            signs = {
                hunk = { "", "" },
                item = { "", "" },
                section = { "", "" },
            },
        }
    },

    {
        -- git gutter signs
        -- https://github.com/lewis6991/gitsigns.nvim
        "lewis6991/gitsigns.nvim",
        opts = {
            signs = {
                add          = { text = '│' },
                change       = { text = '│' },
                delete       = { text = '_' },
                topdelete    = { text = '‾' },
                changedelete = { text = '│' },
                untracked    = { text = '┆' },
            },
            current_line_blame = true,
            on_attach = function(bufnr)
                local gs = require("gitsigns")
                local map = function(lhs, fn, desc)
                    vim.keymap.set("n", lhs, fn, { buffer = bufnr, desc = desc })
                end
                map("]d", function() gs.next_hunk() end, "[diff] next hunk")
                map("[d", function() gs.prev_hunk() end, "[diff] prev hunk")
                map("ga", function() gs.stage_hunk() end, "[diff] accept hunk")
                map("gr", function() gs.reset_hunk() end, "[diff] reject hunk")
                map("g2", function() gs.stage_buffer() end, "[diff] accept all")
                map("g3", function() gs.reset_buffer() end, "[diff] reject all")
                map("gp", function() gs.preview_hunk() end, "[diff] preview hunk")
            end,
        },
    },

    {
        -- https://github.com/sindrets/diffview.nvim
        "sindrets/diffview.nvim",
        opts = {
            keymaps = {
                view = {
                    { "n", "]d", function() require("diffview.actions").select_next_entry() end, { desc = "[diff] next entry" } },
                    { "n", "[d", function() require("diffview.actions").select_prev_entry() end, { desc = "[diff] prev entry" } },
                    { "n", "ga", function() require("diffview.actions").conflict_choose("ours")() end, { desc = "[diff] choose OURS (accept)" } },
                    { "n", "gr", function() require("diffview.actions").conflict_choose("theirs")() end, { desc = "[diff] choose THEIRS (reject)" } },
                    { "n", "g2", function() require("diffview.actions").conflict_choose("all")() end, { desc = "[diff] choose all" } },
                    { "n", "g3", function() require("diffview.actions").conflict_choose("none")() end, { desc = "[diff] discard conflicts" } },
                },
                file_panel = {
                    { "n", "]d", function() require("diffview.actions").select_next_entry() end, { desc = "[diff] next entry" } },
                    { "n", "[d", function() require("diffview.actions").select_prev_entry() end, { desc = "[diff] prev entry" } },
                },
            },
        },
    },
}

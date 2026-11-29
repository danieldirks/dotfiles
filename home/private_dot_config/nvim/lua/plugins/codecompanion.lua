return {
    -- ai integration, local llm via ollama
    -- https://github.com/olimorris/codecompanion.nvim
    --
    -- one model for all strategies: gpt-oss:20b calls tools reliably (needed
    -- for inline edits) and fits in 16gb vram together with its context.
    -- pull with: ollama pull gpt-oss:20b
    {
        "olimorris/codecompanion.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-treesitter/nvim-treesitter",
        },
        keys = {
            { "<leader>a", "", desc = "ai assistant" },
            { "<leader>aa", ":CodeCompanionChat<cr>", mode = { "n" }, desc = "[ai] toggle chat" },
            { "<leader>aa", ":CodeCompanion<cr>", mode = { "v" }, desc = "[ai] implement selection" },
        },
        opts = {
            adapters = {
                http = {
                    ollama = function()
                        return require("codecompanion.adapters").extend("ollama", {
                            opts = { stream = true },  -- inline strategy requires streaming responses
                            schema = {
                                model = { default = "gpt-oss:20b" },
                                num_ctx = { default = 6144 },  -- ollama's default is 2048
                                think = { default = false },
                                keep_alive = { default = "30m" },  -- keep the model loaded between requests
                            },
                        })
                    end,
                },
            },
            display = {
                input = {
                    keymaps = {
                        send = {
                            modes = { n = { "<CR>", "<C-s>" }, i = { "<CR>", "<C-s>" } },
                            description = "Send the prompt",
                        },
                    },
                },
            },
            strategies = {
                shared = {
                    keymaps = {
                        next_hunk = { modes = { n = "]d" } },
                        previous_hunk = { modes = { n = "[d" } },
                    },
                },
                chat = {
                    adapter = "ollama",
                    keymaps = {
                        send = { modes = { n = "<C-cr>", i = "<C-cr>" } },
                        close = { modes = { n = "<C-c>", i = "<C-c>" } },
                    },
                },
                inline = {
                    adapter = "ollama",
                },
                cmd = {
                    adapter = "ollama",
                },
            },
        },
    },
}

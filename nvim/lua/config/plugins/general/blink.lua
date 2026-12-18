require("blink.cmp").setup({
    snippets = {
        preset = "default",
    },
    completion = {
        list = { selection = { preselect = false } },
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 200,
        },
        menu = {
            border = "none",
            draw = {
                treesitter = { "lsp" },
                components = {
                    kind_icon = {
                        text = function(ctx)
                            local icon = ctx.kind_icon
                            if vim.tbl_contains({ "Path" }, ctx.source_name) then
                                local dev_icon, _ = require("nvim-web-devicons").get_icon(ctx.label)
                                if dev_icon then
                                    icon = dev_icon
                                end
                            else
                                icon = require("lspkind").symbol_map[ctx.kind] or ""
                            end

                            return icon .. ctx.icon_gap
                        end,

                        -- Optionally, use the highlight groups from nvim-web-devicons
                        -- You can also add the same function for `kind.highlight` if you want to
                        -- keep the highlight groups in sync with the icons.
                        highlight = function(ctx)
                            local hl = ctx.kind_hl
                            if vim.tbl_contains({ "Path" }, ctx.source_name) then
                                local dev_icon, dev_hl = require("nvim-web-devicons").get_icon(ctx.label)
                                if dev_icon then
                                    hl = dev_hl
                                end
                            end
                            return hl
                        end,
                    }
                },
            },
        },
    },
    sources = {
        min_keyword_length = 3
    },

    cmdline = {
        enabled = true,
        keymap = {
            preset = "cmdline",
            ["<Right>"] = false,
            ["<Left>"] = false,
        },
        completion = {
            list = { selection = { preselect = false } },
            menu = {
                auto_show = true,
                -- auto_show = function(ctx)
                    -- 	return vim.fn.getcmdtype() == ":"
                    -- end,
                },
                ghost_text = { enabled = true },
            },
        },

        keymap = {
            preset = "enter",
            ["<C-y>"] = { "select_and_accept", "fallback" },
        },

        fuzzy = { implementation = "lua" },
    })

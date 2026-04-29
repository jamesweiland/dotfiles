-- plugin to escape insert mode with jj without delay
return {
    "max397574/better-escape.nvim",
    config = function()
        require("better_escape").setup {
            timeout = vim.o.timeoutlen, -- after 'timeout' passes, you can pressthe escape key and the plugin will ignore it
            default_mappings = false,   -- setting this to false removes all the default mappings
            mappings = {
                -- i for insert
                i = {
                    -- first key is j
                    j = {
                        -- second key is also j
                        j = "<Esc>",
                    },
                },
            },
        }
    end
}

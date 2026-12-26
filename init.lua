require("config.lazy")
require("options")
require("keymaps")

vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        if vim.fn.argc() == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
            require("telescope.builtin").find_files({
                hidden = true,
            })
        end
    end,
})

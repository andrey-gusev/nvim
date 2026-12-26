local map = vim.keymap.set
local builtin = require("telescope.builtin")

-- General
map("n", "<Esc>", "<cmd>nohlsearch<CR>")
map("n", "<leader>w", "<cmd>write<CR>")
map("n", "<leader>q", "<cmd>quit<CR>")
map("n", "<leader>Q", "<cmd>quit!<CR>")
map("n", "<leader>x", "<cmd>xit<CR>")
map("n", "<leader>a", "ggVG", { desc = "Select all" })
map("n", "<leader>e", "<cmd>Oil<CR>", { desc = "File explorer" })

-- Telescope
map("n", "<leader>ff", builtin.find_files)
map("n", "<leader>fg", builtin.live_grep)
map("n", "<leader>fb", builtin.buffers)
map("n", "<leader>fr", builtin.oldfiles)
map("n", "<leader>fh", builtin.help_tags)

-- Formatting
map("n", "<leader>f", function()
	require("conform").format({
		async = true,
		lsp_format = "fallback",
	})
end, { desc = "Format buffer" })

-- Splits
map("n", "<leader>sv", "<cmd>vsplit<CR>")
map("n", "<leader>sh", "<cmd>split<CR>")
map("n", "<leader>sc", "<cmd>close<CR>")

-- Window navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Move lines
map("n", "<A-j>", "<cmd>move .+1<CR>")
map("n", "<A-k>", "<cmd>move .-2<CR>")
map("v", "<A-j>", ":move '>+1<CR>gv=gv")
map("v", "<A-k>", ":move '<-2<CR>gv=gv")

-- Better indentation
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Stay centered
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")

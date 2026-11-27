-- fzf-lua configuration
-- https://github.com/ibhagwan/fzf-lua

vim.pack.add({
  { src = "https://github.com/ibhagwan/fzf-lua" },
})

local fzf = require("fzf-lua")

fzf.setup({
  winopts = { preview = { wrap = true } },
})

vim.keymap.set("n", "<leader>ff", fzf.files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", fzf.git_files, { desc = "Find git files" })
vim.keymap.set("n", "<leader>fb", fzf.buffers, { desc = "Find buffers" })
vim.keymap.set("n", "<leader>fh", fzf.helptags, { desc = "Find help tags" })
vim.keymap.set("n", "<leader>fc", fzf.commands, { desc = "Find commands" })
vim.keymap.set("n", "<leader>fr", fzf.registers, { desc = "Find register" })
vim.keymap.set("n", "<leader>fd", fzf.live_grep, { desc = "Live grep" })

-- Files changed on the current branch since it left develop, like in a merge request.
local function branch_diff(opts)
  local base = vim.trim(vim.fn.system({ "git", "merge-base", "origin/develop", "HEAD" }))
  fzf.git_diff(vim.tbl_extend("force", { ref1 = base, ref = "HEAD" }, opts or {}))
end

vim.keymap.set("n", "<leader>gd", branch_diff, { desc = "Diff against develop" })
vim.keymap.set("n", "<leader>gm", function()
  branch_diff({ cmd = "git --no-pager diff --color=always --name-only {ref1} {ref} -- '**/src/main/**'" })
end, { desc = "Diff against develop (main code)" })

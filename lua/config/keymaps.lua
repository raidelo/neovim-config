-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

local switch_to_n = "<C-\\><C-n>" -- switch to normal mode

-- Navigate between windows with `ALT+{h, j, k, l}` and `ALT+{Left, Down, Up, Right}`
local w = switch_to_n .. "<C-w>"
for _, value in pairs({
  { lhs = { "<M-h>", "<M-Left>" }, rhs = w .. "h", helpmsg = "Go to the left window" },
  { lhs = { "<M-j>", "<M-Down>" }, rhs = w .. "j", helpmsg = "Go to the lower window" },
  { lhs = { "<M-k>", "<M-Up>" }, rhs = w .. "k", helpmsg = "Go to the upper window" },
  { lhs = { "<M-l>", "<M-Right>" }, rhs = w .. "l", helpmsg = "Go to the right window" },
}) do
  for _, lhs in pairs(value.lhs) do
    map({ "n", "i", "t" }, lhs, value.rhs, { desc = value.helpmsg })
  end
end

-- Exit from terminal mode
map("t", "<Esc>", switch_to_n)

-- Navigate between buffers
map("n", "<S-Tab>", function()
  vim.cmd("bprevious")
end, { desc = "Go to the previous buffer" })
map("n", "<Tab>", function()
  vim.cmd("bnext")
end, { desc = "Go to the next buffer" })

-- Alternative ways to write the buffer to disk
map("n", "<leader>bw", function()
  vim.cmd("w")
end, { desc = "Write buffer to file" })
map("n", "<leader>bW", function()
  vim.cmd("noautocmd w")
end, { desc = "Write buffer to file (no autocmd)" })

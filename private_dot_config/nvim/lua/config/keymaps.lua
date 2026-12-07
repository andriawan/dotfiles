-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Single <Esc> exits terminal mode in buffer (non-floating) terminals only.
-- Floating terminals (lazygit, toggleterm float, etc.) keep their own <Esc> handling.
vim.keymap.set("t", "<Esc><Esc>", function()
  if vim.api.nvim_win_get_config(0).relative == "" then
    return vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, false, true)
  end
  return vim.api.nvim_replace_termcodes("<Esc>", true, false, true)
end, { expr = true, desc = "Exit Terminal Mode (buffer terminals)" })

vim.api.nvim_create_autocmd("FileType", {
  pattern = "java",
  callback = function()
    -- Core Navigation Mappings
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Java: Go to Definition", buffer = true })
    vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "Java: Go to References", buffer = true })
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { desc = "Java: Go to Implementation", buffer = true })
    vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Java: Hover Documentation", buffer = true })
    vim.keymap.set("n", "gs", vim.lsp.buf.document_symbol, { desc = "LSP: List Document Symbols", buffer = true })
  end,
})

vim.keymap.set("n", "<C-p>", "<leader>fF", { remap = true })
vim.keymap.set("n", "fj", "<leader>sC", { remap = true })
vim.keymap.set("n", "<C-S-o>", "<leader>ss", { remap = true })
vim.keymap.set("n", "<C-2>", ":enew | terminal<CR>", { desc = "Open terminal in new buffer" })
vim.keymap.set("n", "<c-n>", ":enew<cr>", { desc = "new empty buffer" })
vim.keymap.set("t", "hh", [[<C-\><C-n><cmd>ToggleTerm<CR>]], { desc = "Toggle terminal" })
vim.keymap.set("t", "<C-w>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
vim.keymap.set("n", "hh", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal" })
vim.keymap.set({ "n", "t" }, "hj", "<C-/>", { remap = true, desc = "Alias for Ctrl+/" })

vim.keymap.set("n", "<leader>tn", function()
  vim.cmd("tabnew | terminal")
end, { desc = "Open Terminal (New Tab)" })

vim.keymap.set("n", "<leader>rd", function()
  vim.cmd("tabnew | terminal npm run dev")
end, { desc = "Run npm run dev" })

-- Replaces your current mapping but injects "direction=float" dynamically
-- vim.keymap.set({ "n", "t" }, "hh", function()
--   local count = vim.v.count > 0 and vim.v.count or 1
--   vim.cmd(count .. "ToggleTerm direction=tab")
-- end, { desc = "Toggle Floating Terminal with Count" })

-- Normal Mode: Press <leader>tn to create a named floating terminal
vim.keymap.set("n", "<leader>tn", function()
  vim.ui.input({ prompt = "Terminal Name: " }, function(name)
    if not name or name == "" then
      return
    end

    -- Find the next available terminal ID so you don't overwrite existing ones
    local next_id = 1
    while vim.fn.bufexists("toggleterm#" .. next_id) == 1 do
      next_id = next_id + 1
    end

    -- Spawns the next terminal ID as a float with your custom name
    vim.cmd(string.format('%dToggleTerm direction=horizontal name="%s"', next_id, name))
  end)
end, { desc = "create named float terminal" })

-- terminal mode: standard toggle-to-close handler for named terminals
-- vim.keymap.set("t", "hh", function()
--   local id = vim.b.toggle_number or 1
--   vim.cmd(id .. "toggleterm")
-- end, { desc = "close current floating terminal" })

-- normal mode: press <leader>ts to view and pick from active terminals
vim.keymap.set("n", "<leader>ts", "<cmd>TermSelect<cr>", { desc = "select active terminal" })
vim.keymap.set({ "n", "i" }, "ff", function()
  vim.cmd("stopinsert")
  Snacks.picker.grep_buffers()
end)

-- Search words across all project files with Ctrl+Shift+f
vim.keymap.set("n", "fd", function()
  Snacks.picker.grep()
end, { desc = "Grep Project Files" })

vim.keymap.set("i", "jj", "<Esc>", { desc = "Exit insert mode with jj" })
vim.keymap.set("t", "jj", [[<C-\><C-n>]], { desc = "Exit terminal mode with jj" })

local map = vim.keymap.set

local function has(mod)
  return package.loaded[mod] ~= nil or pcall(require, mod)
end

local function picker()
  local p = vim.g.leanvim_picker or "snacks"
  if p == "snacks" and has("snacks") and _G.Snacks and Snacks.picker then
    return "snacks"
  end
  if p == "fzf" and has("fzf-lua") then
    return "fzf"
  end
  return "telescope"
end

local function pick_files()
  local p = picker()
  if p == "snacks" then
    return Snacks.picker.files()
  elseif p == "fzf" then
    return require("fzf-lua").files()
  else
    return require("telescope.builtin").find_files()
  end
end

local function pick_grep()
  local p = picker()
  if p == "snacks" then
    return Snacks.picker.grep()
  elseif p == "fzf" then
    return require("fzf-lua").live_grep()
  else
    return require("telescope.builtin").live_grep()
  end
end

local function pick_buffers()
  local p = picker()
  if p == "snacks" then
    return Snacks.picker.buffers()
  elseif p == "fzf" then
    return require("fzf-lua").buffers()
  else
    return require("telescope.builtin").buffers()
  end
end

local function pick_help()
  local p = picker()
  if p == "snacks" then
    return Snacks.picker.help()
  elseif p == "fzf" then
    return require("fzf-lua").help_tags()
  else
    return require("telescope.builtin").help_tags()
  end
end

local function bufdelete()
  if has("snacks") and _G.Snacks and Snacks.bufdelete then
    Snacks.bufdelete()
  else
    vim.cmd("bdelete")
  end
end


map({ "n", "i", "v" }, "<C-s>", "<cmd>w<cr>", { desc = "Save file" })

-- Move to window using the <ctrl> hjkl keys
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Resize window using <ctrl> arrow keys
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })

-- Move Lines
map("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
map("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

-- buffers
map("n", "<leader>bd", bufdelete, { desc = "Delete Buffer" })

-- Quick quit
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })


-- Picker (Snacks | Telescope | FZF-Lua)
map("n", "<leader>ff", pick_files, { desc = "Find files" })
map("n", "<leader>fg", pick_grep, { desc = "Live grep" })
map("n", "<leader>fb", pick_buffers, { desc = "Buffers" })
map("n", "<leader>fh", pick_help, { desc = "Help" })
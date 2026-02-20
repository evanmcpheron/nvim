---@class leanvim.util.comment
local M = {}

---Toggle line comments for an inclusive line range.
---Uses Comment.nvim's API and temporarily moves the cursor so the plugin
---applies the operation correctly to the target range.
---
---@param start_line integer 1-based start line
---@param end_line integer 1-based end line
function M.toggle_comment_range(start_line, end_line)
  -- Safely require Comment.nvim. If it's missing, fail gracefully.
  local comment_api_available, comment_api = pcall(require, "Comment.api")
  if not comment_api_available then
    vim.notify("Comment.nvim not available", vim.log.levels.ERROR)
    return
  end

  -- Guard clause: invalid input
  if not start_line or not end_line then
    return
  end

  -- Normalize range so start_line is always <= end_line
  if start_line > end_line then
    start_line, end_line = end_line, start_line
  end

  -- Number of lines in the inclusive range
  local line_count = end_line - start_line + 1
  if line_count < 1 then
    return
  end

  -- Save cursor position so we can restore it after commenting
  local original_cursor_position = vim.api.nvim_win_get_cursor(0)

  -- Comment.nvim's count-based toggle works from the current cursor line,
  -- so move the cursor to the start of the target range.
  vim.api.nvim_win_set_cursor(0, { start_line, 0 })

  -- Toggle comment linewise for `line_count` lines
  comment_api.toggle.linewise.count(line_count)

  -- Restore the user's cursor position
  vim.api.nvim_win_set_cursor(0, original_cursor_position)
end

---Resolve a line range from a text object (e.g. "ip", "ap", "i{", "a}").
---It briefly enters Visual mode, selects the text object, reads the visual marks,
---then exits Visual mode and returns the selected start/end line numbers.
---
---@param textobj string
---@return integer|nil start_line, integer|nil end_line
function M.range_from_textobj(textobj)
  -- Try to perform: `v{textobj}` (example: "vi{")
  -- If the text object is invalid in the current context, this can fail.
  local did_select_text_object = pcall(vim.cmd, "normal v" .. textobj)
  if not did_select_text_object then
    return nil, nil
  end

  -- Exit Visual mode cleanly after selection
  local escape_key = vim.api.nvim_replace_termcodes("<Esc>", true, false, true)
  vim.api.nvim_feedkeys(escape_key, "nx", false)

  -- Visual selection line marks:
  -- '< = start of visual selection
  -- '> = end of visual selection
  local selection_start_line = vim.fn.getpos("'<")[2]
  local selection_end_line = vim.fn.getpos("'>")[2]

  -- If marks weren't set, selection didn't work
  if selection_start_line == 0 or selection_end_line == 0 then
    return nil, nil
  end

  -- Normalize order so start <= end
  if selection_start_line > selection_end_line then
    selection_start_line, selection_end_line = selection_end_line, selection_start_line
  end

  return selection_start_line, selection_end_line
end

---Simulate a user action that:
---1) Enters visual mode
---2) Selects a text object
---3) Runs a follow-up key sequence (usually one of your mappings)
---
---Example:
---  M.run_visual_then("i{", "<leader>xx")
---This effectively behaves like typing: `vi{<leader>xx`
---
---@param textobj string Text object like "ip", "ap", "i{", etc.
---@param subkeys string Follow-up key sequence (can include <leader>, <Esc>, etc.)
function M.run_visual_then(textobj, subkeys)
  -- Build the full key sequence as if the user typed it
  local key_sequence = "v" .. textobj .. subkeys

  -- Expand special keycodes like <leader>, <Esc>, etc.
  local termcode_sequence = vim.api.nvim_replace_termcodes(key_sequence, true, false, true)

  -- Feed keys with remaps enabled ("m") so user mappings in `subkeys` still work
  vim.api.nvim_feedkeys(termcode_sequence, "m", false)
end

return M

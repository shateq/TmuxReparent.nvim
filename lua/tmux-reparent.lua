local M = {}

M.__on_exit = function(obj)
  vim.notify(vim.inspect(obj))
end

---@return boolean
M.has_session = function()
  ---@type {code: number, signal: number, stderr: string, stdout: string}
  local obj = vim.system({ "tmux", "has-session" }, { text = true }):wait()
  -- local obj = vim.system({ "tmux", "has-session" }, { text = true }, M.__on_exit):wait()
  return obj.code == 0
end

---@param server_name any
---@return number exit_code
M.new_window = function(server_name)
  local cmd = "nvim --remote-ui --server " .. server_name
  local obj = vim.system({ "tmux", "new-window", cmd }, { text = true }):wait()
  return obj.code
end

---@param target_session number
M.detach_and_new_window = function(target_session)
  target_session = target_session or 0

  local server = vim.api.nvim_get_vvar("servername")
  if server == nil then
    vim.notify("No servername vvar")
    return
  end

  if not M.has_session() then
    vim.notify(
      "No running tmux session detected. You should create it yourself, nvim can only create one to attach to in the background.",
      3)
    return
  end

  if M.new_window(server) == 0 then
    vim.notify("New window created in current session")
  else
    vim.notify("Couldn't open new window inside of this tmux session", 4)
  end
  vim.cmd("detach")
end

return M

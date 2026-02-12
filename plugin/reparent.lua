vim.api.nvim_create_user_command("TmuxReparent", function()
  require "tmux-reparent".detach()
end, { desc = "Open new window in current tmux session and detach nvim client" })

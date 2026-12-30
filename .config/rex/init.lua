-- Migrated from ~/.tmux.conf (prefix ctrl+space)
rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })
rex.bind("ctrl+space>r", "client.config.reload")
rex.bind("ctrl+space>ctrl+a", "pane.focus_next")
rex.bind("ctrl+space>ctrl+t", "pane.split", { direction = "down" })

-- vim-tmux-navigator pane focus (tmux.conf:34-37).
-- When vim/nvim/fzf is in the foreground, the key goes to it; nvim's
-- navigator calls `rex focus DIR` itself when it reaches the edge of its splits.
local terminal = "com.superlogical.terminal"
local passthrough = { vim = true, nvim = true, view = true, vimdiff = true, fzf = true }

local function navigate(direction)
  return function(ctx)
    local p = ctx.block_id and rex.block.call(terminal, "process", { block_id = ctx.block_id })
    local fg = p and p.foreground and p.foreground.name
    if fg and passthrough[fg] then
      return false -- unhandled: Rex sends the key to the terminal
    end
    rex.session.focus_direction{ direction = direction }
    return true
  end
end

rex.bind("ctrl+h", navigate("left"))
rex.bind("ctrl+j", navigate("down"))
rex.bind("ctrl+k", navigate("up"))
rex.bind("ctrl+l", navigate("right"))

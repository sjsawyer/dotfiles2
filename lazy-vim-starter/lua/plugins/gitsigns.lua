-- Toggle gitsigns against the merge-base with origin/master: marks branch-only changes
-- (committed + uncommitted) in the sign column and highlights the changed lines.
local base_ref = "origin/master"
local active = false

return {
  "lewis6991/gitsigns.nvim",
  keys = {
    {
      "<leader>ghm",
      function()
        local gs = require("gitsigns")
        if active then
          gs.reset_base(true)
        else
          local base = vim.trim(vim.fn.system({ "git", "-C", LazyVim.root.git(), "merge-base", base_ref, "HEAD" }))
          if vim.v.shell_error ~= 0 then
            vim.notify("git merge-base " .. base_ref .. " HEAD failed", vim.log.levels.ERROR)
            return
          end
          gs.change_base(base, true)
        end
        active = not active
        gs.toggle_linehl(active)
      end,
      desc = "Toggle branch diff vs master",
    },
  },
}

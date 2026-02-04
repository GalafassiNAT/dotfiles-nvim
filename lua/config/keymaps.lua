local map = vim.keymap.set

map("n", "<leader>gb", function()
  if Snacks and Snacks.picker then
    Snacks.picker.git_branches({
      all = true,
    })
  else
    vim.notify(
      "Nenhum plugin de busca (Picker) encontrado. Instale o fzf-lua ou telescope via LazyExtras.",
      vim.log.levels.WARN
    )
  end
end, { desc = "Git Branches" })

map("n", "<leader>gB", function()
  local gs = require("gitsigns")
  gs.blame_line({ full = true })
end, { desc = "Git Blame Line" })

map("n", "<leader>gw", function()
  local url = vim.fn.system("git remote get-url origin"):gsub("\n", "")
  if url == "" then
    return
  end
  if url:match("^git@") then
    url = url:gsub(":", "/"):gsub("^git@", "https://")
  end
  vim.ui.open(url)
end, { desc = "Git Web (Browse)" })

vim.keymap.set("n", "<leader>ce", function()
  local line = vim.fn.line(".") - 1

  local diagnostics = vim.diagnostic.get(0, { lnum = line })

  if #diagnostics > 0 then
    local msg = diagnostics[1].message

    vim.fn.setreg("+", msg)

    vim.notify("Error copied to the clipboard!", vim.log.levels.INFO)
  else
    vim.notify("No diagnostics found on the current line.", vim.log.levels.WARN)
  end
end, { desc = "Copy Line Diagnostic" })

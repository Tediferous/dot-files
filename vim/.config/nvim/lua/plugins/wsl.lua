if vim.env.WSL_DISTRO_NAME then
  vim.g.clipboard = {
    name = "WslClipboard",
    copy = {
      ["+"] = "clip.exe",
      ["*"] = "clip.exe",
    },
    paste = {
      ["+"] = [[powershell.exe -NoProfile -Command "[Console]::Write((Get-Clipboard -Raw).Replace("`r", ""))"]],
      ["*"] = [[powershell.exe -NoProfile -Command "[Console]::Write((Get-Clipboard -Raw).Replace("`r", ""))"]],
    },
    cache_enabled = 0,
  }
end
return {}

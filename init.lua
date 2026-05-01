vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.clipboard = "unnamedplus"

if vim.fn.has("win32") == 1 then
    vim.opt.shell = "cmd.exe"
    -- The /c is crucial here; it tells CMD to execute the string and exit
    vim.opt.shellcmdflag = "/s /c"
    vim.opt.shellquote = ""
    -- shellxquote being ( ) instead of " " often fixes the "blank shell" bug
    vim.opt.shellxquote = "("
    vim.opt.shellpipe = ">"
    vim.opt.shellredir = ">"
end

require("config.lazy")

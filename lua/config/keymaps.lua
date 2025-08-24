-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local debug_ident = "echo [Debug] Build"
local release_ident = "echo [Release] Build"

local rsvars = '"C:/Program Files (x86)/Embarcadero/Studio/23.0/bin/rsvars.bat"'

local debug_build = "MSBuild /t:Build /p:config=Debug"
local release_build = "MSBuild /t:Build /p:config=Release"
local cmd_debug = '!cmd /c "' .. debug_ident .. " && " .. rsvars .. " && " .. debug_build .. '"'
local cmd_release = '!cmd /c "' .. release_ident .. " && " .. rsvars .. " && " .. release_build .. '"'

local function build_debug()
  vim.notify("Building Delphi Project [Debug]..")
  vim.defer_fn(function()
    vim.cmd(cmd_debug)
  end, 100)
end

local function build_release()
  local cmd = vim.notify("Building Delphi Project [Release]..")
  vim.defer_fn(function()
    vim.cmd(cmd_release)
  end, 100)
end

local function build_both()
  vim.notify("Building Delphi Project [Debug] and [Release]")
  vim.defer_fn(function()
    build_debug()
    vim.defer_fn(build_release, 100)
  end, 100)
end

local function ptop()
  local filepath = vim.fn.expand("%:p")
  -- print("test")
  -- print(filepath)
  local config_path = vim.fn.stdpath("config") .. "\\format\\ptop.cfg"
  local cmd = string.format("ptop -l 255 -c %s %s %s", config_path, filepath, filepath)
  vim.fn.system(cmd)
  vim.cmd("edit!")
  -- vim.notify(cmd)
end

local map = LazyVim.safe_keymap_set

map("n", "<leader>rd", build_debug, { desc = "Build Debug (Delphi 12)" })
map("n", "<leader>rr", build_release, { desc = "Build Release (Delphi 12)" })
map("n", "<leader>rb", build_both, { desc = "Build Both (Delphi 12)" })
map("n", "<leader>cp", ptop, { desc = "Format w/ ptop" })

local M = {}

function M.setup()

end

---@return string?
function M.get_link_string()
    local line = vim.api.nvim_get_current_line()
    local col = vim.api.nvim_win_get_cursor(0)[2] + 1

    for start_pos, url, end_pos in line:gmatch("()%[[^]]-%]%(([^)]+)%)()") do
        if col >= start_pos and col < end_pos then
            return url
        end
    end

    return nil
end

function M.create_link()
    local old_reg = vim.fn.getreg("z")
    local clipboard_reg = (vim.fn.has("linux") == 1 or vim.fn.has("unix") == 1) and "+" or "*"

    local link = vim.fn.trim(vim.fn.getreg(clipboard_reg))

    if not link:match("^http.*") then
        vim.api.nvim_feedkeys("P", "n", false)
        return
    end

    -- Yank selected area to `z` register.
    vim.cmd('normal! gV"zy')
    local word = vim.fn.getreg("z")

    -- Create link string.
    local new_text = string.format("[%s](%s)", word, link)
    -- Set new text to `z` register.
    vim.fn.setreg("z", new_text)

    -- Put `z` register to selected area
    vim.cmd('normal! gv"zP')

    -- Recover old register
    vim.fn.setreg("z", old_reg)
end

return M

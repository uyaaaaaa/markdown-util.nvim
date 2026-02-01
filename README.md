# markdown-util.nvim

A simple Neovim plugin for markdown related utilities.

## 🚀Features

1. Create markdown links from visual selection with URL in clipboard.
2. Get URL from a markdown link.

## 🛠Installation

Using `lazy.nvim`:

```lua
use {
    'uyaaaaaa/markdown-util.nvim',
    config = function()
        require('markdown-util').setup()
    end
}
```

## Usage

### 1. Create a markdown link

1. Copy a URL to your clipboard.
2. Visually select the text you want to turn into a link.
3. Press `p`.

The selected text will be formatted as a markdown link with the URL from your clipboard.

For example, if you have `https://www.google.com` in your clipboard and you select the word `Google`, after pressing `p` it will become `[Google](https://www.google.com)`.

### 2. Get URL from a markdown link

The function `require('markdown-util').get_link_string()` can be used to get the URL from a markdown link under the cursor. You can map this to a key of your choice.

Example:

```lua
vim.keymap.set("n", "<leader>gl", function()
    local url = require('markdown-util').get_link_string()
    if url then
        print("Link URL: " .. url)
    else
        print("No link found under cursor")
    end
end, { silent = true, desc = "Get link URL" })
```

## ⚙️Configuration

This plugin does not have any configuration options yet. The `setup()` function is there for future extensions.


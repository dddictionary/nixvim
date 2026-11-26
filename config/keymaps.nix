{
  globals.mapleader = " ";

  keymaps = [
    {
      key = "<leader>ff";
      action = "<cmd>Explore<CR>";
      options = {
        desc = "Open file explorer";
      };
    }
    {
      key = "<leader>cf";
      action = ":saveas ";
      options = {
        desc = "Copy current file to new name (Save As)";
      };
    }
    {
      key = "<leader><leader>";
      action = "<c-^>";
      options = {
        desc = "Switch to alternate buffer";
      };
    }
    {
      key = ";";
      action = ":";
      options = {
        desc = "Enter command mode";
      };
    }
    {
      key = "<C-h>";
      action = "<cmd>nohlsearch<cr>";
      mode = [
        "n"
        "v"
      ];
      options = {
        desc = "Clear search highlighting";
      };
    }
    {
      key = "gl";
      action = "<cmd>lua vim.diagnostic.open_float(0, {scope='line', border='rounded'})<CR>";
      mode = ["n"];
      options = {
        desc = "Show line diagnostics";
      };
    }
    # Delete to black hole register (don't override paste buffer)
    {
      key = "d";
      action = "\"_d";
      mode = ["n" "v"];
      options = {
        desc = "Delete without yanking";
      };
    }
    {
      key = "D";
      action = "\"_D";
      mode = ["n"];
      options = {
        desc = "Delete to end of line without yanking";
      };
    }
    {
      key = "dd";
      action = "\"_dd";
      mode = ["n"];
      options = {
        desc = "Delete line without yanking";
      };
    }
    # Leader+d to actually cut (delete and yank)
    {
      key = "<leader>d";
      action = "d";
      mode = ["n" "v"];
      options = {
        desc = "Cut (delete and yank)";
      };
    }
    {
      key = "<leader>D";
      action = "D";
      mode = ["n"];
      options = {
        desc = "Cut to end of line";
      };
    }
    # Harpoon: add current file to list
    {
      key = "<leader>a";
      action.__raw = ''
        function()
          require('harpoon'):list():add()
        end
      '';
      mode = ["n"];
      options = {
        desc = "Add file to Harpoon";
      };
    }
    # Harpoon: open UI to view/manage marks
    {
      key = "<C-e>";
      action.__raw = ''
        function()
          local harpoon = require('harpoon')
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end
      '';
      mode = ["n"];
      options = {
        desc = "Toggle Harpoon menu";
      };
    }
    # Harpoon: jump to slots 1..5 with leader+1..5
    {
      key = "<leader>1";
      action.__raw = "function() require('harpoon'):list():select(1) end";
      mode = ["n"];
      options = {
        desc = "Harpoon file 1";
      };
    }
    {
      key = "<leader>2";
      action.__raw = "function() require('harpoon'):list():select(2) end";
      mode = ["n"];
      options = {
        desc = "Harpoon file 2";
      };
    }
    {
      key = "<leader>3";
      action.__raw = "function() require('harpoon'):list():select(3) end";
      mode = ["n"];
      options = {
        desc = "Harpoon file 3";
      };
    }
    {
      key = "<leader>4";
      action.__raw = "function() require('harpoon'):list():select(4) end";
      mode = ["n"];
      options = {
        desc = "Harpoon file 4";
      };
    }
    {
      key = "<leader>5";
      action.__raw = "function() require('harpoon'):list():select(5) end";
      mode = ["n"];
      options = {
        desc = "Harpoon file 5";
      };
    }
    {
      key = "<leader>fp";
      action = "<cmd> :let @+ = expand('%:p:.')<cr>";
      mode = ["n"];
      options = {
        desc = "Copy relative file path";
      };
    }
    # System clipboard yank/paste
    {
      key = "<leader>y";
      action = "\"+y";
      mode = ["n" "v"];
      options = {
        desc = "Yank to system clipboard";
      };
    }
    {
      key = "<leader>Y";
      action = "\"+Y";
      mode = ["n"];
      options = {
        desc = "Yank line to system clipboard";
      };
    }
    {
      key = "<leader>p";
      action = "\"+p";
      mode = ["n" "v"];
      options = {
        desc = "Paste from system clipboard";
      };
    }
    {
      key = "<leader>P";
      action = "\"+P";
      mode = ["n" "v"];
      options = {
        desc = "Paste before from system clipboard";
      };
    }
    # fzf-lua keymaps
    {
      key = "<leader>pf";
      action.__raw = "function() require('fzf-lua').files({ hidden = true }) end";
      mode = ["n"];
      options = {
        desc = "Find files (fzf)";
      };
    }
    {
      key = "<leader>ps";
      action.__raw = "require('fzf-lua').live_grep";
      mode = ["n"];
      options = {
        desc = "Live grep (fzf)";
      };
    }
    # Quickfix navigation and management
    {
      key = "]q";
      action = "<cmd>cnext<CR>";
      mode = ["n"];
      options = {
        desc = "Next quickfix item";
      };
    }
    {
      key = "[q";
      action = "<cmd>cprev<CR>";
      mode = ["n"];
      options = {
        desc = "Previous quickfix item";
      };
    }
    {
      key = "<leader>qo";
      action = "<cmd>copen<CR>";
      mode = ["n"];
      options = {
        desc = "Open quickfix list";
      };
    }
    {
      key = "<leader>qc";
      action = "<cmd>cclose<CR>";
      mode = ["n"];
      options = {
        desc = "Close quickfix list";
      };
    }
    # Overseer task runner
    {
      key = "<leader>tr";
      action = "<cmd>OverseerRun<CR>";
      mode = ["n"];
      options = {
        desc = "Run task (Overseer)";
      };
    }
    {
      key = "<leader>tt";
      action = "<cmd>OverseerToggle<CR>";
      mode = ["n"];
      options = {
        desc = "Toggle task list (Overseer)";
      };
    }
    # Gitsigns navigation and actions
    {
      key = "]c";
      action.__raw = "function() require('gitsigns').next_hunk() end";
      mode = ["n"];
      options = {
        desc = "Next git hunk";
      };
    }
    {
      key = "[c";
      action.__raw = "function() require('gitsigns').prev_hunk() end";
      mode = ["n"];
      options = {
        desc = "Previous git hunk";
      };
    }
    {
      key = "<leader>hs";
      action.__raw = "require('gitsigns').stage_hunk";
      mode = ["n" "v"];
      options = {
        desc = "Stage hunk";
      };
    }
    {
      key = "<leader>hp";
      action.__raw = "require('gitsigns').preview_hunk";
      mode = ["n"];
      options = {
        desc = "Preview hunk";
      };
    }
    {
      key = "<leader>hb";
      action.__raw = "function() require('gitsigns').blame_line{full=true} end";
      mode = ["n"];
      options = {
        desc = "Blame line";
      };
    }
    # Git keymaps using fzf-lua
    {
      key = "<leader>gs";
      action.__raw = "require('fzf-lua').git_status";
      mode = ["n"];
      options = {
        desc = "Git status (fzf)";
      };
    }
    {
      key = "<leader>gc";
      action.__raw = "require('fzf-lua').git_commits";
      mode = ["n"];
      options = {
        desc = "Git commits (fzf)";
      };
    }
    {
      key = "<leader>gC";
      action.__raw = "require('fzf-lua').git_bcommits";
      mode = ["n"];
      options = {
        desc = "Git buffer commits (fzf)";
      };
    }
    {
      key = "<leader>gb";
      action.__raw = "require('fzf-lua').git_branches";
      mode = ["n"];
      options = {
        desc = "Git branches (fzf)";
      };
    }
    {
      key = "<leader>gS";
      action.__raw = "require('fzf-lua').git_stash";
      mode = ["n"];
      options = {
        desc = "Git stash (fzf)";
      };
    }
    {
      key = "<leader>gf";
      action.__raw = "require('fzf-lua').git_files";
      mode = ["n"];
      options = {
        desc = "Git files (fzf)";
      };
    }
    # Rustaceanvim keymaps
    {
      key = "<leader>ca";
      action = "<cmd>lua vim.lsp.buf.code_action()<CR>";
      mode = ["n" "v"];
      options = {
        desc = "Code actions (browse LSP suggestions)";
      };
    }
    {
      key = "<leader>rr";
      action.__raw = "function() vim.cmd.RustLsp('runnables') end";
      mode = ["n"];
      options = {
        desc = "Rust runnables";
      };
    }
    {
      key = "<leader>rd";
      action.__raw = "function() vim.cmd.RustLsp('debuggables') end";
      mode = ["n"];
      options = {
        desc = "Rust debuggables";
      };
    }
    {
      key = "<leader>re";
      action.__raw = "function() vim.cmd.RustLsp('explainError') end";
      mode = ["n"];
      options = {
        desc = "Explain error under cursor";
      };
    }
    {
      key = "<leader>rm";
      action.__raw = "function() vim.cmd.RustLsp('expandMacro') end";
      mode = ["n"];
      options = {
        desc = "Expand macro";
      };
    }
    {
      key = "<leader>rc";
      action.__raw = "function() vim.cmd.RustLsp('openCargo') end";
      mode = ["n"];
      options = {
        desc = "Open Cargo.toml";
      };
    }
    {
      key = "<leader>rp";
      action.__raw = "function() vim.cmd.RustLsp('parentModule') end";
      mode = ["n"];
      options = {
        desc = "Go to parent module";
      };
    }
    {
      key = "<leader>rj";
      action.__raw = "function() vim.cmd.RustLsp('joinLines') end";
      mode = ["n" "v"];
      options = {
        desc = "Join lines (Rust-aware)";
      };
    }
    {
      key = "<leader>rh";
      action.__raw = "function() vim.cmd.RustLsp{'hover', 'actions'} end";
      mode = ["n"];
      options = {
        desc = "Hover with actions (Rust)";
      };
    }
    {
      key = "<leader>rw";
      action.__raw = "function() vim.cmd.RustLsp('reloadWorkspace') end";
      mode = ["n"];
      options = {
        desc = "Reload Cargo workspace";
      };
    }
    {
      key = "<leader>ri";
      action.__raw = ''
        function()
          local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
          vim.lsp.inlay_hint.enable(not enabled, { bufnr = 0 })
        end
      '';
      mode = ["n"];
      options = {
        desc = "Toggle inlay type hints";
      };
    }
    # Claude Code
    {
      key = "<leader>cc";
      action = "<cmd>ClaudeCode<CR>";
      mode = ["n"];
      options = {
        desc = "Toggle Claude Code";
      };
    }
    {
      key = "<leader>cs";
      action = "<cmd>ClaudeCodeSend<CR>";
      mode = ["v"];
      options = {
        desc = "Send selection to Claude Code";
      };
    }
    # Pi
    {
      key = "<leader>ai";
      action = "<cmd>Pi<CR>";
      mode = ["n"];
      options = {
        desc = "Send to Pi";
      };
    }
    {
      key = "<leader>ai";
      action = "<cmd>Pi<CR>";
      mode = ["v"];
      options = {
        desc = "Send selection to Pi";
      };
    }
    # Config reload
    {
      key = "<leader>vr";
      action = "<cmd>source $MYVIMRC<CR>";
      mode = ["n"];
      options = {
        desc = "Reload nvim config";
      };
    }
  ];

  # Markdown-only keymaps (buffer-local via ftplugin)
  files."ftplugin/markdown.lua".keymaps = [
    {
      key = "<leader>mr";
      action = "<cmd>RenderMarkdown toggle<CR>";
      mode = ["n"];
      options = {
        buffer = true;
        desc = "Toggle in-buffer Markdown rendering";
      };
    }
    {
      key = "<leader>mp";
      action = "<cmd>MarkdownPreviewToggle<CR>";
      mode = ["n"];
      options = {
        buffer = true;
        desc = "Toggle browser Markdown preview";
      };
    }
  ];
}

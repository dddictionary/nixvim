{lib, ...}: {
  plugins = {
    telescope = {
      enable = true;
      extensions = {
        fzf-native.enable = true;
        file-browser.enable = true;
      };
      settings = {
        defaults = {
          file_ignore_patterns = [
            "^.git/"
            "node_modules/"
          ];
        };
        pickers = {
          find_files = {
            hidden = true;
          };
        };
      };
    };

    fzf-lua = {
      enable = true;
      settings = {
        grep = {
          rg_opts = "--column --line-number --no-heading --color=always --smart-case --max-columns=4096 --fixed-strings -e";
        };
        git = {
          status = {
            cmd = "git status -su";
            previewer = "git_diff";
          };
          commits = {
            cmd = "git log --color --pretty=format:'%C(yellow)%h%Creset %Cgreen(%><(12)%cr%><|(12))%Creset %s %C(blue)<%an>%Creset'";
            preview = "git show --color {1}";
          };
          bcommits = {
            cmd = "git log --color --pretty=format:'%C(yellow)%h%Creset %Cgreen(%><(12)%cr%><|(12))%Creset %s %C(blue)<%an>%Creset' {file}";
            preview = "git show --color {1} -- {file}";
          };
          branches = {
            cmd = "git branch --all --color";
            preview = "git log --graph --pretty=format:'%C(yellow)%h%Creset %Cgreen(%><(12)%cr%><|(12))%Creset %s %C(blue)<%an>%Creset' {1}";
          };
        };
      };
      luaConfig.post = ''
        -- Use fzf-lua for vim.ui.select (used by overseer and others)
        require('fzf-lua').register_ui_select()
      '';
    };

    harpoon = {
      enable = true;
      enableTelescope = true;
      autoLoad = true;
    };

    which-key.enable = true;

    auto-save = {
      enable = true;
      settings = {
        condition = ''
          function(buf)
            return require("auto-save.utils.data").not_in(
              vim.fn.getbufvar(buf, "&filetype"),
              { "harpoon" }
            )
          end
        '';
      };
    };

    gitlinker = {
      enable = true;
      settings.callbacks = {
        "delta.shopify.io" = lib.nixvim.mkRaw ''
          function(url_data)
            url_data.host = "github.com"
            return require("gitlinker.hosts").get_github_type_url(url_data)
          end
        '';
        "gitstream.shopify.io" = lib.nixvim.mkRaw ''
          function(url_data)
            url_data.host = "github.com"
            return require("gitlinker.hosts").get_github_type_url(url_data)
          end
        '';
      };
    };

    gitsigns = {
      enable = true;
      settings = {
        signs = {
          add = {
            text = "│";
          };
          change = {
            text = "│";
          };
          delete = {
            text = "_";
          };
          topdelete = {
            text = "‾";
          };
          changedelete = {
            text = "~";
          };
          untracked = {
            text = "┆";
          };
        };
        current_line_blame = false;
        current_line_blame_opts = {
          virt_text = true;
          virt_text_pos = "eol";
          delay = 1000;
        };
      };
    };

    autoclose = {
      enable = true;
      settings.keys = {
        "(" = {
          escape = false;
          close = true;
          pair = "()";
        };
        "[" = {
          escape = false;
          close = true;
          pair = "[]";
        };
        "{" = {
          escape = false;
          close = true;
          pair = "{}";
        };
        # autoclose deep-merges these with its defaults, so quotes have to be
        # explicitly turned off (otherwise typing "don't" inserts an extra ').
        "\"" = {
          escape = false;
          close = false;
          pair = "\"\"";
        };
        "'" = {
          escape = false;
          close = false;
          pair = "''";
        };
        "`" = {
          escape = false;
          close = false;
          pair = "``";
        };
      };
      settings.options = {
        # don't auto-pair when the cursor sits right before a word/bracket,
        # e.g. typing ( in front of existing text
        disable_when_touch = true;
        disabled_filetypes = [ "text" "markdown" "gitcommit" ];
      };
    };

    rustaceanvim = {
      enable = true;
      autoLoad = true;
      settings = {
        tools = {
          # Use project's rustfmt configuration
          fmt = {
            command = "cargo";
            args = ["fmt" "--" "--emit=stdout"];
          };
        };
        server = {
          default_settings = {
            rust-analyzer = {
              rustfmt = {
                # Use rustfmt from the project's cargo
                enable = true;
                # Let rust-analyzer use the project's rustfmt config
                extraArgs = [];
              };
            };
          };
        };
      };
    };

    # Enhanced quickfix window
    quicker = {
      enable = true;
    };

    # Task runner for running tests, builds, linters, etc
    overseer = {
      enable = true;
      settings = {
        templates = [];
      };
      luaConfig.post = ''
        -- Register custom Ruby typecheck template
        require("overseer").register_template({
          name = "Ruby typecheck",
          builder = function()
            return {
              cmd = { "sh" },
              args = {
                "-c",
                "bin/typecheck 2>&1 | sed 's/\\x1b\\[[0-9;]*m//g' | grep '^[a-z].*:[0-9]*:'"
              },
              components = {
                {
                  "on_output_quickfix",
                  open = true,
                  errorformat = "%f:%l: %m",
                },
                "default"
              },
            }
          end,
          condition = {
            filetype = { "ruby" },
          },
        })
      '';
    };

    # Claude Code IDE integration (buffers sync live, no manual :e needed)
    claudecode = {
      enable = true;
      settings.auto_start = false;
    };
    # nixvim auto-enables this as a dependency of claudecode, but it's an
    # unrelated plugin (greggh/claude-code.nvim) that also defines a
    # :ClaudeCode command, colliding with the one above.
    claude-code.enable = false;

    # Markdown preview in browser
    markdown-preview = {
      enable = true;
      settings = {
        auto_start = 0;
        auto_close = 1;
        refresh_slow = 0;
        command_for_global = 0;
        open_to_the_world = 0;
        browser = "";
        echo_preview_url = 0;
        preview_options = {
          disable_sync_scroll = 0;
          disable_filename = 0;
        };
        theme = "dark";
      };
    };
  };

  # claudecode.nvim auto-enables dependencies.claude-code, which would pull in
  # nixpkgs' (unfree) claude-code package onto PATH. Skip that and let the
  # plugin find the `claude` binary already provided by home-manager.
  dependencies.claude-code.enable = false;
}

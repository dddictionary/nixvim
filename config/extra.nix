{pkgs, ...}: {
  extraPlugins = [
    (pkgs.vimUtils.buildVimPlugin {
      pname = "pi-nvim";
      version = "0.2.4";
      src = pkgs.fetchFromGitHub {
        owner = "carderne";
        repo = "pi-nvim";
        rev = "fbc6f12652234f03d2fe729adbcc3ff61ca7d39a";
        hash = "sha256-yJzhyABIWltle7DJlSUXLAAZ0BFzZuzr/qW0sqHVzZc=";
      };
    })
    (pkgs.vimUtils.buildVimPlugin {
      pname = "callgraph.nvim";
      version = "unstable-7fdcd15";
      src = pkgs.fetchFromGitHub {
        owner = "barreiroleo";
        repo = "callgraph.nvim";
        rev = "7fdcd15e1e32ee9a5e79514344f0469b8f274f04";
        hash = "sha256-+pSfV7GUPRcTe2UuJajw+89vAg7cElKMtA6THuc8xZQ=";
      };
    })
    pkgs.vimPlugins.vim-rails
  ];

  extraPackages = [ pkgs.graphviz ];

  extraConfigLua = ''
    require("pi-nvim").setup({ set_default_keymaps = false })
    require("callgraph").setup({})
  '';

  keymaps = map (entry: {
    mode = "n";
    key = "<leader>c" + entry.key;
    action.__raw = ''function() require("callgraph").run({ direction = "${entry.direction}" }) end'';
    options.desc = "Callgraph: " + entry.description;
  }) [
    { key = "i"; direction = "in"; description = "incoming calls"; }
    { key = "o"; direction = "out"; description = "outgoing calls"; }
    { key = "m"; direction = "mix"; description = "mixed calls"; }
  ];

  withRuby = false;
}

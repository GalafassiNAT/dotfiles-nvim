return {
  {

    "stevearc/oil.nvim",

    opts = {

      -- Desativa o oil como explorador padrão (para não conflitar com neo-tree)

      default_file_explorer = false,

      -- Opções de visualização

      view_options = {

        show_hidden = true,
      },

      -- Configuração da janela flutuante

      float = {

        padding = 5,

        max_width = 70,

        max_height = 30,

        border = "rounded",
      },
    },

    -- CORREÇÃO AQUI: Note que existe uma chaves { } extra envolvendo o atalho

    keys = {

      {

        "-",

        "<CMD>Oil --float<CR>",

        desc = "Abrir Oil (Flutuante)",
      },
    },

    dependencies = { "nvim-tree/nvim-web-devicons" },
  },
}

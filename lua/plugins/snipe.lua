return {
  "leath-dub/snipe.nvim",
  keys = {
    {"fj", function () require("snipe").open_buffer_menu() end, desc = "Open Snipe buffer menu [F]ile [J]ump"}
  },
  opts = {
      ui = {
          position = "cursor",
          open_win_override = {
              border="rounded"
          }
      },
      hints = {
          dictionary = "awerfsdjiolk"
      }
  }
}

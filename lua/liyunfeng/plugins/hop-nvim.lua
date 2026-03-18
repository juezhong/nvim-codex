return {
  "hadronized/hop.nvim",
  lazy = "VeryLazy",
  keys = {
    {
      ".",
      mode = { "n", "x", "o" },
      function()
        require("hop").hint_words({ multi_windows = true })
      end,
      desc = "Jump Any Word",
    },
  },
  config = function()
    local hop = require("hop")
    hop.setup()
  end,
}

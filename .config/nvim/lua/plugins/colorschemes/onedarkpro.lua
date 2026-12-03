-- https://github.com/olimorris/onedarkpro.nvim
-- "onelight" matches the Ghostty One Light palette (#fafafa / #383a42)
-- Syntax colors follow the IntelliJ "Light" editor scheme
-- (~/Library/Application Support/JetBrains/IntelliJIdea2025.3/colors/_@user_Light.icls)

-- IntelliJ "Light" colors (custom ones + IntelliJ Light defaults)
local ij = {
  text = "#080808", -- default text, identifiers, fields, parameters
  black = "#000000", -- classes, this/super, instance methods
  keyword = "#bd1c1c", -- custom
  func = "#8f3ccc", -- custom: function declaration and call
  string = "#0e2993", -- custom
  number = "#0248a1", -- custom
  annotation = "#0151b9", -- custom: metadata / annotations
  link = "#006dcc", -- custom: ctrl-clickable
  comment = "#8c8c8c", -- IntelliJ Light default
  constant = "#871094", -- IntelliJ Light default: static final fields
  tag = "#0033b3", -- IntelliJ Light default: XML/HTML tags
  attribute = "#174ad4", -- IntelliJ Light default: XML/HTML attributes
}

return {
  "olimorris/onedarkpro.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    colors = {
      onelight = {
        bg = "#fafafa",
        fg = ij.text,
      },
    },
    highlights = {
      -- Same selection color as Ghostty
      Visual = { bg = "#bfceff" },

      -- Noice mini messages / LSP progress (bottom right): solid box, dark text
      NoiceMini = { fg = ij.text, bg = "#e9e9eb" },
      NoiceMiniBorder = { fg = "#a0a1a7", bg = "#e9e9eb" },
      NoiceLspProgressTitle = { fg = "#4f525e" },
      NoiceLspProgressClient = { fg = ij.func, bold = true },
      NoiceLspProgressSpinner = { fg = ij.keyword },

      -- Base
      Normal = { fg = ij.text, bg = "#fafafa" },
      Identifier = { fg = ij.text },
      Comment = { fg = ij.comment, italic = true },
      ["@comment"] = { link = "Comment" },
      ["@comment.documentation"] = { fg = ij.comment, italic = true },

      -- Keywords (true/false/null are keywords in IntelliJ)
      Keyword = { fg = ij.keyword },
      Statement = { fg = ij.keyword },
      Conditional = { fg = ij.keyword },
      Repeat = { fg = ij.keyword },
      Exception = { fg = ij.keyword },
      StorageClass = { fg = ij.keyword },
      Include = { fg = ij.keyword },
      Boolean = { fg = ij.keyword },
      ["@keyword"] = { fg = ij.keyword },
      ["@keyword.function"] = { fg = ij.keyword },
      ["@keyword.return"] = { fg = ij.keyword },
      ["@keyword.operator"] = { fg = ij.keyword },
      ["@keyword.import"] = { fg = ij.keyword },
      ["@keyword.conditional"] = { fg = ij.keyword },
      ["@keyword.repeat"] = { fg = ij.keyword },
      ["@keyword.exception"] = { fg = ij.keyword },
      ["@keyword.modifier"] = { fg = ij.keyword },
      ["@keyword.type"] = { fg = ij.keyword },
      ["@boolean"] = { fg = ij.keyword },
      ["@constant.builtin"] = { fg = ij.keyword },

      -- Functions
      Function = { fg = ij.func },
      ["@function"] = { fg = ij.func },
      ["@function.call"] = { fg = ij.func },
      ["@function.method"] = { fg = ij.func },
      ["@function.method.call"] = { fg = ij.func },
      ["@function.builtin"] = { fg = ij.func },
      ["@constructor"] = { fg = ij.func },

      -- Literals
      String = { fg = ij.string },
      Character = { fg = ij.string },
      ["@string"] = { fg = ij.string },
      ["@string.escape"] = { fg = ij.tag },
      ["@character"] = { fg = ij.string },
      Number = { fg = ij.number },
      Float = { fg = ij.number },
      ["@number"] = { fg = ij.number },
      ["@number.float"] = { fg = ij.number },

      -- Variables, fields, parameters, types
      ["@variable"] = { fg = ij.text },
      ["@variable.member"] = { fg = ij.text },
      ["@variable.parameter"] = { fg = ij.text },
      ["@variable.builtin"] = { fg = ij.black }, -- this / super
      ["@property"] = { fg = ij.text },
      ["@operator"] = { fg = ij.text },
      ["@punctuation.delimiter"] = { fg = ij.text },
      ["@punctuation.bracket"] = { fg = ij.text },
      Type = { fg = ij.black },
      ["@type"] = { fg = ij.black },
      ["@type.builtin"] = { fg = ij.keyword }, -- int, boolean, void...
      ["@module"] = { fg = ij.text },
      Constant = { fg = ij.constant, italic = true },
      ["@constant"] = { fg = ij.constant, italic = true },

      -- Annotations
      ["@attribute"] = { fg = ij.annotation },
      ["@annotation"] = { fg = ij.annotation },

      -- Markup / links
      ["@tag"] = { fg = ij.tag },
      ["@tag.attribute"] = { fg = ij.attribute },
      ["@tag.delimiter"] = { fg = ij.tag },
      ["@markup.link.url"] = { fg = ij.link, underline = true },
      Underlined = { fg = ij.link, underline = true },

      -- LSP semantic tokens (these win over treesitter)
      ["@lsp.type.function"] = { fg = ij.func },
      ["@lsp.type.method"] = { fg = ij.func },
      ["@lsp.type.property"] = { fg = ij.text },
      ["@lsp.type.variable"] = { fg = ij.text },
      ["@lsp.type.parameter"] = { fg = ij.text },
      ["@lsp.type.class"] = { fg = ij.black },
      ["@lsp.type.interface"] = { fg = ij.black },
      ["@lsp.type.enum"] = { fg = ij.black },
      ["@lsp.type.type"] = { fg = ij.black },
      ["@lsp.type.namespace"] = { fg = ij.text },
      ["@lsp.type.enumMember"] = { fg = ij.constant, italic = true },
      ["@lsp.type.annotation"] = { fg = ij.annotation },
      ["@lsp.type.decorator"] = { fg = ij.annotation },
      ["@lsp.type.keyword"] = { fg = ij.keyword },
      ["@lsp.type.string"] = { fg = ij.string },
      ["@lsp.type.number"] = { fg = ij.number },
      ["@lsp.typemod.property.static"] = { fg = ij.constant, italic = true },
    },
  },
}

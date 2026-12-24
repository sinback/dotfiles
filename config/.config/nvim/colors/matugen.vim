" matugen-generated colorscheme for Neovim
" Source: ~/.config/matugen/templates/nvim-colors.vim
" Output: ~/.config/nvim/colors/matugen.vim


let g:colors_name = "matugen"
" --- Editor background ---
hi Normal       guibg=#0B090A guifg=#dfe3e8

" --- Classic syntax groups ---
hi Comment      guibg=NONE guifg=#c1c7ce gui=italic

hi Constant     guibg=NONE guifg=#cec0e8
hi String       guibg=NONE guifg=#94cdf7
hi Character    guibg=NONE guifg=#94cdf7
hi Number       guibg=NONE guifg=#cec0e8
hi Boolean      guibg=NONE guifg=#cec0e8
hi Float        guibg=NONE guifg=#cec0e8

hi Identifier   guibg=NONE guifg=#dfe3e8
hi Function     guibg=NONE guifg=#94cdf7            gui=bold

hi Statement    guibg=NONE guifg=#94cdf7            gui=bold
hi Conditional  guibg=NONE guifg=#94cdf7            gui=bold,italic
hi Repeat       guibg=NONE guifg=#94cdf7            gui=bold
hi Label        guibg=NONE guifg=#c9e6ff
hi Operator     guibg=NONE guifg=#b7c9d9
hi Keyword      guibg=NONE guifg=#94cdf7            gui=bold
hi Exception    guibg=NONE guifg=#ffb4ab              gui=bold

hi PreProc      guibg=NONE guifg=#4c4163
hi Include      guibg=NONE guifg=#94cdf7            gui=bold
hi Define       guibg=NONE guifg=#94cdf7            gui=bold
hi Macro        guibg=NONE guifg=#004c6e

hi Type         guibg=NONE guifg=#b7c9d9          gui=italic
hi StorageClass guibg=NONE guifg=#b7c9d9
hi Structure    guibg=NONE guifg=#b7c9d9          gui=italic
hi Typedef      guibg=NONE guifg=#b7c9d9          gui=italic

hi Special      guibg=NONE guifg=#c9e6ff
hi SpecialChar  guibg=NONE guifg=#4c4163
hi Tag          guibg=NONE guifg=#94cdf7
hi Delimiter    guibg=NONE guifg=#c1c7ce
hi Underlined   guibg=NONE guifg=#94cdf7            gui=underline
hi Todo         guibg=NONE guifg=#4c4163 gui=bold
hi Title        guibg=NONE guifg=#94cdf7            gui=bold

hi Error        guibg=#93000a guifg=#ffdad6
hi StatusLine   guibg=#94cdf7         guifg=#00344d
hi StatusLineNC guibg=#004c6e guifg=#c9e6ff
hi Selection    guibg=#41474d

" --- Treesitter captures ---
hi link @comment              Comment
hi link @comment.todo         Todo
hi @comment.note    guibg=NONE guifg=#94cdf7   gui=bold
hi @comment.warning guibg=NONE guifg=#cec0e8  gui=bold
hi @comment.error   guibg=NONE guifg=#ffb4ab     gui=bold

hi link @string               String
hi link @string.escape        Special
hi link @string.special       Special
hi link @character            Character
hi link @character.special    Special
hi link @number               Number
hi link @boolean              Boolean
hi link @float                Float
hi link @constant             Constant
hi link @constant.builtin     Constant
hi link @constant.macro       Macro

hi link @variable             Identifier
hi link @variable.builtin     Identifier
hi link @variable.member      Identifier
hi @variable.parameter guibg=NONE guifg=#93000a gui=italic
hi link @property             Identifier
hi link @field                Identifier

hi link @function             Function
hi link @function.call        Function
hi link @function.builtin     Function
hi link @function.macro       Macro
hi link @function.method      Function
hi link @function.method.call Function
hi link @method               Function
hi link @method.call          Function
hi link @constructor          Special

hi link @keyword              Statement
hi link @keyword.return       Statement
hi link @keyword.function     Statement
hi link @keyword.operator     Statement
hi link @keyword.import       Include
hi @keyword.conditional guibg=NONE guifg=#94cdf7 gui=bold,italic
hi link @keyword.repeat       Repeat
hi link @keyword.exception    Exception
hi link @conditional          Conditional
hi link @repeat               Repeat
hi link @include              Include
hi link @exception            Exception

hi link @type                 Type
hi link @type.builtin         Type
hi link @type.definition      Type
hi link @type.qualifier       StorageClass
hi @namespace guibg=NONE guifg=#b7c9d9 gui=italic
hi link @module               Type

hi link @operator             Operator
hi link @punctuation.delimiter Delimiter
hi link @punctuation.bracket  Delimiter
hi link @punctuation.special  Special

hi link @attribute            Statement
hi link @label                Label

" HTML/Svelte/JSX tags
hi link @tag                  Statement
hi link @tag.builtin          Statement
hi @tag.attribute guibg=NONE guifg=#cec0e8 gui=italic
hi link @tag.delimiter        Delimiter

" Markup (markdown, docstrings, etc.)
hi link @markup.heading       Title
hi @markup.bold guibg=NONE guifg=#94cdf7            gui=bold
hi @markup.italic guibg=NONE guifg=#b7c9d9        gui=italic
hi @markup.strikethrough guibg=NONE guifg=#c1c7ce gui=strikethrough
hi @markup.link guibg=NONE guifg=#94cdf7            gui=underline
hi @markup.link.url guibg=NONE guifg=#94cdf7        gui=italic,underline
hi @markup.raw guibg=NONE guifg=#eaddff
hi @markup.quote guibg=NONE guifg=#4c4163 gui=italic
hi @markup.list guibg=NONE guifg=#b7c9d9

" --- Svelte region tinting (requires after/queries/svelte/highlights.scm) ---
hi @svelte.script_block guibg=#181c20
hi @svelte.style_block  guibg=#262a2e

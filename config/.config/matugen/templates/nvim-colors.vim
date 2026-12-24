" matugen-generated colorscheme for Neovim
" Source: ~/.config/matugen/templates/nvim-colors.vim
" Output: ~/.config/nvim/colors/matugen.vim


let g:colors_name = "matugen"
" --- Editor background ---
hi Normal       guibg=#0B090A guifg={{ colors.on_background.default.hex }}

" --- Classic syntax groups ---
hi Comment      guibg=NONE guifg={{ colors.on_surface_variant.default.hex }} gui=italic

hi Constant     guibg=NONE guifg={{ colors.tertiary.default.hex }}
hi String       guibg=NONE guifg={{ colors.primary.default.hex }}
hi Character    guibg=NONE guifg={{ colors.primary.default.hex }}
hi Number       guibg=NONE guifg={{ colors.tertiary.default.hex }}
hi Boolean      guibg=NONE guifg={{ colors.tertiary.default.hex }}
hi Float        guibg=NONE guifg={{ colors.tertiary.default.hex }}

hi Identifier   guibg=NONE guifg={{ colors.on_background.default.hex }}
hi Function     guibg=NONE guifg={{ colors.primary.default.hex }}            gui=bold

hi Statement    guibg=NONE guifg={{ colors.primary.default.hex }}            gui=bold
hi Conditional  guibg=NONE guifg={{ colors.primary.default.hex }}            gui=bold,italic
hi Repeat       guibg=NONE guifg={{ colors.primary.default.hex }}            gui=bold
hi Label        guibg=NONE guifg={{ colors.primary_fixed.default.hex }}
hi Operator     guibg=NONE guifg={{ colors.secondary.default.hex }}
hi Keyword      guibg=NONE guifg={{ colors.primary.default.hex }}            gui=bold
hi Exception    guibg=NONE guifg={{ colors.error.default.hex }}              gui=bold

hi PreProc      guibg=NONE guifg={{ colors.tertiary_container.default.hex }}
hi Include      guibg=NONE guifg={{ colors.primary.default.hex }}            gui=bold
hi Define       guibg=NONE guifg={{ colors.primary.default.hex }}            gui=bold
hi Macro        guibg=NONE guifg={{ colors.primary_container.default.hex }}

hi Type         guibg=NONE guifg={{ colors.secondary.default.hex }}          gui=italic
hi StorageClass guibg=NONE guifg={{ colors.secondary.default.hex }}
hi Structure    guibg=NONE guifg={{ colors.secondary.default.hex }}          gui=italic
hi Typedef      guibg=NONE guifg={{ colors.secondary.default.hex }}          gui=italic

hi Special      guibg=NONE guifg={{ colors.primary_fixed.default.hex }}
hi SpecialChar  guibg=NONE guifg={{ colors.tertiary_container.default.hex }}
hi Tag          guibg=NONE guifg={{ colors.primary.default.hex }}
hi Delimiter    guibg=NONE guifg={{ colors.on_surface_variant.default.hex }}
hi Underlined   guibg=NONE guifg={{ colors.primary.default.hex }}            gui=underline
hi Todo         guibg=NONE guifg={{ colors.tertiary_container.default.hex }} gui=bold
hi Title        guibg=NONE guifg={{ colors.primary.default.hex }}            gui=bold

hi Error        guibg={{ colors.error_container.default.hex }} guifg={{ colors.on_error_container.default.hex }}
hi StatusLine   guibg={{ colors.primary.default.hex }}         guifg={{ colors.on_primary.default.hex }}
hi StatusLineNC guibg={{ colors.primary_container.default.hex }} guifg={{ colors.on_primary_container.default.hex }}
hi Selection    guibg={{ colors.outline_variant.default.hex }}

" --- Treesitter captures ---
hi link @comment              Comment
hi link @comment.todo         Todo
hi @comment.note    guibg=NONE guifg={{ colors.primary.default.hex }}   gui=bold
hi @comment.warning guibg=NONE guifg={{ colors.tertiary.default.hex }}  gui=bold
hi @comment.error   guibg=NONE guifg={{ colors.error.default.hex }}     gui=bold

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
hi @variable.parameter guibg=NONE guifg={{ colors.error_container.default.hex }} gui=italic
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
hi @keyword.conditional guibg=NONE guifg={{ colors.primary.default.hex }} gui=bold,italic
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
hi @namespace guibg=NONE guifg={{ colors.secondary.default.hex }} gui=italic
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
hi @tag.attribute guibg=NONE guifg={{ colors.tertiary.default.hex }} gui=italic
hi link @tag.delimiter        Delimiter

" Markup (markdown, docstrings, etc.)
hi link @markup.heading       Title
hi @markup.bold guibg=NONE guifg={{ colors.primary.default.hex }}            gui=bold
hi @markup.italic guibg=NONE guifg={{ colors.secondary.default.hex }}        gui=italic
hi @markup.strikethrough guibg=NONE guifg={{ colors.on_surface_variant.default.hex }} gui=strikethrough
hi @markup.link guibg=NONE guifg={{ colors.primary.default.hex }}            gui=underline
hi @markup.link.url guibg=NONE guifg={{ colors.primary.default.hex }}        gui=italic,underline
hi @markup.raw guibg=NONE guifg={{ colors.on_tertiary_container.default.hex }}
hi @markup.quote guibg=NONE guifg={{ colors.tertiary_container.default.hex }} gui=italic
hi @markup.list guibg=NONE guifg={{ colors.secondary.default.hex }}

" --- Svelte region tinting (requires after/queries/svelte/highlights.scm) ---
hi @svelte.script_block guibg={{ colors.surface_container_low.default.hex }}
hi @svelte.style_block  guibg={{ colors.surface_container_high.default.hex }}

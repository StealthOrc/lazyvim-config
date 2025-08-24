# Common Lisp Setup in Neovim

## Quick Start

1. **Install vlime server (required for REPL)**:
   ```lisp
   ;; In SBCL REPL:
   (ql:quickload :vlime)
   ```

2. **Start vlime server**:
   ```lisp
   ;; In SBCL REPL:
   (vlime:main :port 7002)
   ```

3. **Connect from Neovim**:
   - Open a `.lisp` file in Neovim
   - Press `,cc` to connect to the server
   - Use `,ss` to send expression under cursor to REPL
   - Use `,se` to evaluate expression and show result

## Key Bindings (Leader = comma)

- `,cc` - Connect to vlime server
- `,ss` - Send expression under cursor
- `,se` - Evaluate expression
- `,sf` - Send current function
- `,sl` - Send current line
- `,sr` - Send selected region (visual mode)
- `,i` - Interrupt evaluation
- `,I` - Inspect symbol
- `,d` - Show documentation
- `,xr` - Restart vlime server

## Features

- Syntax highlighting via TreeSitter
- Rainbow parentheses for better readability
- REPL integration with vlime
- Auto-completion
- Documentation lookup

## Troubleshooting

If you get errors:
1. Make sure SBCL is installed and in PATH
2. Install vlime in Quicklisp: `(ql:quickload :vlime)`
3. Start vlime server before connecting from Neovim
4. Restart Neovim after plugin installation

## Alternative: Simple workflow without REPL

If you don't need REPL integration, you can just:
1. Edit `.lisp` files with syntax highlighting
2. Run them directly: `sbcl --load yourfile.lisp`
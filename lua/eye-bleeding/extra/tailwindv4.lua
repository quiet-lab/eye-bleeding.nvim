local util = require("eye-bleeding.util")

local M = {}

--- @param colors ColorScheme
function M.generate(colors)
  local tailwindv4 = util.template(
    [[
@theme inline {
  --color-eye-bleeding-bg: oklch(from ${bg} l c h);
  --color-eye-bleeding-bg-dark: oklch(from ${bg_dark} l c h);
  --color-eye-bleeding-bg-dark1: oklch(from ${bg_dark1} l c h);
  --color-eye-bleeding-bg-float: var(--color-eye-bleeding-bg-dark);
  --color-eye-bleeding-bg-highlight: oklch(from ${bg_highlight} l c h);
  --color-eye-bleeding-bg-popup: var(--color-eye-bleeding-bg-dark);
  --color-eye-bleeding-bg-search: var(--color-eye-bleeding-blue0);
  --color-eye-bleeding-bg-sidebar: var(--color-eye-bleeding-bg-dark);
  --color-eye-bleeding-bg-statusline: var(--color-eye-bleeding-bg-dark);
  --color-eye-bleeding-bg-visual: oklch(from ${bg_visual} l c h);
  --color-eye-bleeding-black: oklch(from ${black} l c h);
  --color-eye-bleeding-black-bright: oklch(from ${terminal.black_bright} l c h);
  --color-eye-bleeding-blue: oklch(from ${blue} l c h);
  --color-eye-bleeding-blue-bright: oklch(from ${terminal.blue_bright} l c h);
  --color-eye-bleeding-blue0: oklch(from ${blue0} l c h);
  --color-eye-bleeding-blue1: oklch(from ${blue1} l c h);
  --color-eye-bleeding-blue2: oklch(from ${blue2} l c h);
  --color-eye-bleeding-blue5: oklch(from ${blue5} l c h);
  --color-eye-bleeding-blue6: oklch(from ${blue6} l c h);
  --color-eye-bleeding-blue7: oklch(from ${blue7} l c h);
  --color-eye-bleeding-border: var(--color-eye-bleeding-black);
  --color-eye-bleeding-border-highlight: oklch(from ${border_highlight} l c h);
  --color-eye-bleeding-comment: oklch(from ${comment} l c h);
  --color-eye-bleeding-cyan: oklch(from ${cyan} l c h);
  --color-eye-bleeding-cyan-bright: oklch(from ${terminal.cyan_bright} l c h);
  --color-eye-bleeding-dark3: oklch(from ${dark3} l c h);
  --color-eye-bleeding-dark5: oklch(from ${dark5} l c h);
  --color-eye-bleeding-diff-add: oklch(from ${diff.add} l c h);
  --color-eye-bleeding-diff-change: oklch(from ${diff.change} l c h);
  --color-eye-bleeding-diff-delete: oklch(from ${diff.delete} l c h);
  --color-eye-bleeding-diff-text: var(--color-eye-bleeding-blue7);
  --color-eye-bleeding-error: var(--color-eye-bleeding-red1);
  --color-eye-bleeding-fg: oklch(from ${fg} l c h);
  --color-eye-bleeding-fg-dark: oklch(from ${fg_dark} l c h);
  --color-eye-bleeding-fg-float: var(--color-eye-bleeding-fg);
  --color-eye-bleeding-fg-gutter: oklch(from ${fg_gutter} l c h);
  --color-eye-bleeding-fg-sidebar: var(--color-eye-bleeding-fg-dark);
  --color-eye-bleeding-git-add: oklch(from ${git.add} l c h);
  --color-eye-bleeding-git-change: oklch(from ${git.change} l c h);
  --color-eye-bleeding-git-delete: oklch(from ${git.delete} l c h);
  --color-eye-bleeding-git-ignore: var(--color-eye-bleeding-dark3);
  --color-eye-bleeding-green: oklch(from ${green} l c h);
  --color-eye-bleeding-green-bright: oklch(from ${terminal.green_bright} l c h);
  --color-eye-bleeding-green1: oklch(from ${green1} l c h);
  --color-eye-bleeding-green2: oklch(from ${green2} l c h);
  --color-eye-bleeding-hint: var(--color-eye-bleeding-teal);
  --color-eye-bleeding-info: var(--color-eye-bleeding-blue2);
  --color-eye-bleeding-magenta: oklch(from ${magenta} l c h);
  --color-eye-bleeding-magenta-bright: oklch(from ${terminal.magenta_bright} l c h);
  --color-eye-bleeding-magenta2: oklch(from ${magenta2} l c h);
  --color-eye-bleeding-orange: oklch(from ${orange} l c h);
  --color-eye-bleeding-purple: oklch(from ${purple} l c h);
  --color-eye-bleeding-rainbow1: var(--color-eye-bleeding-blue);
  --color-eye-bleeding-rainbow2: var(--color-eye-bleeding-yellow);
  --color-eye-bleeding-rainbow3: var(--color-eye-bleeding-green);
  --color-eye-bleeding-rainbow4: var(--color-eye-bleeding-teal);
  --color-eye-bleeding-rainbow5: var(--color-eye-bleeding-magenta);
  --color-eye-bleeding-rainbow6: var(--color-eye-bleeding-purple);
  --color-eye-bleeding-rainbow7: var(--color-eye-bleeding-orange);
  --color-eye-bleeding-rainbow8: var(--color-eye-bleeding-red);
  --color-eye-bleeding-red: oklch(from ${red} l c h);
  --color-eye-bleeding-red-bright: oklch(from ${terminal.red_bright} l c h);
  --color-eye-bleeding-red1: oklch(from ${red1} l c h);
  --color-eye-bleeding-teal: oklch(from ${teal} l c h);
  --color-eye-bleeding-todo: var(--color-eye-bleeding-blue);
  --color-eye-bleeding-warning: var(--color-eye-bleeding-yellow);
  --color-eye-bleeding-yellow: oklch(from ${yellow} l c h);
  --color-eye-bleeding-yellow-bright: oklch(from ${terminal.yellow_bright} l c h);
}]],
    colors
  )

  return tailwindv4
end

return M

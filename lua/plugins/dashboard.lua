-- Dashboard header: vintage Apple logo in the classic six-color rainbow
local logo = {
  [[                    'c.]],
  [[                 ,xNMM.]],
  [[               .OMMMMo]],
  [[               OMMM0,]],
  [[     .;loddo:' loolloddol;.]],
  [[   cKMMMMMMMMMMNWMMMMMMMMMM0:]],
  [[ .KMMMMMMMMMMMMMMMMMMMMMMMWd.]],
  [[ XMMMMMMMMMMMMMMMMMMMMMMMX.]],
  [[;MMMMMMMMMMMMMMMMMMMMMMMM:]],
  [[:MMMMMMMMMMMMMMMMMMMMMMMM:]],
  [[.MMMMMMMMMMMMMMMMMMMMMMMMX.]],
  [[ kMMMMMMMMMMMMMMMMMMMMMMMMWd.]],
  [[ .XMMMMMMMMMMMMMMMMMMMMMMMMMMk]],
  [[  .XMMMMMMMMMMMMMMMMMMMMMMMMK.]],
  [[    kMMMMMMMMMMMMMMMMMMMMMMd]],
  [[     ;KMMMMMMMWXXWMMMMMMMk.]],
  [[       .cooc,.    .,coo:.]],
}

-- 1976 Apple logo stripes, top to bottom; `last` is the final logo line of each stripe
local stripes = {
  { last = 4, fg = "#61BB46" }, -- green (leaf)
  { last = 7, fg = "#FDB827" }, -- yellow
  { last = 10, fg = "#F5821F" }, -- orange
  { last = 13, fg = "#E03A3E" }, -- red
  { last = 15, fg = "#963D97" }, -- purple
  { last = 17, fg = "#009DDC" }, -- blue
}

local function stripe_hl(line_nr)
  for n, s in ipairs(stripes) do
    if line_nr <= s.last then
      return "AppleLogo" .. n
    end
  end
  return "AppleLogo" .. #stripes
end

local function set_stripe_hls()
  for n, s in ipairs(stripes) do
    vim.api.nvim_set_hl(0, "AppleLogo" .. n, { fg = s.fg })
  end
end

return {
  "folke/snacks.nvim",
  opts = function(_, opts)
    set_stripe_hls()
    vim.api.nvim_create_autocmd("ColorScheme", { callback = set_stripe_hls })

    -- pad lines to equal width so per-line centering doesn't distort the logo
    local width = 0
    for _, line in ipairs(logo) do
      width = math.max(width, vim.fn.strdisplaywidth(line))
    end

    local header = {}
    for i, line in ipairs(logo) do
      line = line .. string.rep(" ", width - vim.fn.strdisplaywidth(line))
      header[#header + 1] = { text = { { line, hl = stripe_hl(i) } }, align = "center" }
    end
    header[#header].padding = 1

    opts.dashboard = opts.dashboard or {}
    opts.dashboard.sections = vim.list_extend(header, {
      { section = "keys", gap = 1, padding = 1 },
      { section = "startup" },
    })
  end,
}

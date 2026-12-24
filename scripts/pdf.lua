-- LaTeX cannot embed GIFs: use <name>_final.png, the last frame, instead.
function Image(img)
  img.src = img.src:gsub("%.gif$", "_final.png")
  return img
end

-- MathJax \color{#E9692C}: LaTeX wants \color[HTML]{E9692C}, Typst conversion supports no color
function Math(m)
  local color = FORMAT:match("latex") and "\\color[HTML]{%1}" or ""
  m.text = m.text:gsub("\\color{#(%x+)}", color)
  return m
end

-- Videos cannot be embedded: link to the online copy
function Link(link)
  local video = link.target:match("^%.%./(videos/.+)$")
  if video then
    local url = "https://arviz-devs.github.io/EABM/" .. video
    return pandoc.Link(url, url)
  end
end

-- Remove terminal color codes from tracebacks
function CodeBlock(block)
  block.text = block.text:gsub("\27%[[%d;]*m", "")
  return block
end

-- The first page has an invisible title (a left-to-right mark), which looks broken in print
function Header(header)
  if header.level == 1 and pandoc.utils.stringify(header):gsub("[%s\u{200E}]", "") == "" then
    header.content = {pandoc.Str("Preface")}
    return header
  end
end

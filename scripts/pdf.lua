-- LaTeX cannot embed GIFs: use <name>_final.png, the last frame, instead.
function Image(img)
  img.src = img.src:gsub("%.gif$", "_final.png")
  return img
end

-- LaTeX wants \color[HTML]{E9692C}, MathJax \color{#E9692C}
function Math(m)
  m.text = m.text:gsub("\\color{#(%x+)}", "\\color[HTML]{%1}")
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

-- closing-slide.lua
-- Generates a closing slide from YAML metadata (closing-slide key)

local function get_meta_string(meta, key)
  if meta[key] then
    return pandoc.utils.stringify(meta[key])
  end
  return nil
end

local function get_closing_config(meta)
  local cs = meta["closing-slide"]
  if not cs then return nil end

  local config = {}

  -- Check enabled flag
  if cs["enabled"] then
    local enabled = pandoc.utils.stringify(cs["enabled"])
    if enabled == "false" then return nil end
  else
    return nil
  end

  config.message = get_meta_string(cs, "message") or "Thank you for your attention!"
  config.photo = get_meta_string(cs, "photo")

  -- Parse links
  config.links = {}
  if cs["links"] then
    local links = cs["links"]
    if links["website"] then
      config.links.website = pandoc.utils.stringify(links["website"])
    end
    if links["linkedin"] then
      config.links.linkedin = pandoc.utils.stringify(links["linkedin"])
    end
    if links["github"] then
      config.links.github = pandoc.utils.stringify(links["github"])
    end
    if links["twitter"] then
      config.links.twitter = pandoc.utils.stringify(links["twitter"])
    end
  end

  return config
end

function Pandoc(doc)
  local config = get_closing_config(doc.meta)
  if not config then return doc end

  -- Build the links HTML
  local links_html = ""
  if config.links.website then
    links_html = links_html .. '<li><a href="' .. config.links.website .. '" target="_blank"><i class="fas fa-home"></i> ' .. config.links.website:gsub("https?://", "") .. '</a></li>\n'
  end
  if config.links.linkedin then
    links_html = links_html .. '<li><a href="https://www.linkedin.com/in/' .. config.links.linkedin .. '/" target="_blank"><i class="fab fa-linkedin"></i> ' .. config.links.linkedin .. '</a></li>\n'
  end
  if config.links.github then
    links_html = links_html .. '<li><a href="https://github.com/' .. config.links.github .. '" target="_blank"><i class="fab fa-github"></i> ' .. config.links.github .. '</a></li>\n'
  end
  if config.links.twitter then
    links_html = links_html .. '<li><a href="https://twitter.com/' .. config.links.twitter .. '/" target="_blank"><i class="fab fa-twitter"></i> ' .. config.links.twitter .. '</a></li>\n'
  end

  -- Build photo HTML
  local photo_html = ""
  if config.photo then
    photo_html = '<img src="' .. config.photo .. '" class="picture" style="vertical-align: middle; width: 30%; height: auto;" />'
  end

  -- Resolve logo path relative to the extension
  local logo_path = "assets/logo.svg"

  -- Build the full slide HTML
  local slide_html = [[
<section id="closing-slide" class="center center-x slide level1" data-state="hide-menubar">
<style>
.closing-table-text {
  text-align: center !important;
  font-size: 2em;
  padding-bottom: 1em !important;
}
.closing-row-bottom {
  text-align: center !important;
  padding-top: 2em !important;
}
</style>
<table width="100%">
<tbody>
  <tr>
    <td colspan="2" class="closing-table-text">]] .. config.message .. [[</td>
  </tr>
  <tr>
    <td class="closing-row-bottom" style="vertical-align: baseline; width: 50%;">
      <img src="]] .. logo_path .. [[" style="vertical-align: middle; width: 60%; height: auto;" />
      ]] .. photo_html .. [[
    </td>
    <td class="closing-row-bottom" style="vertical-align: middle; width: 50%;">
      <ul style="list-style: none;">
        ]] .. links_html .. [[
      </ul>
    </td>
  </tr>
</tbody>
</table>
</section>
]]

  -- Append the closing slide as a raw HTML block
  table.insert(doc.blocks, pandoc.RawBlock("html", slide_html))

  return doc
end

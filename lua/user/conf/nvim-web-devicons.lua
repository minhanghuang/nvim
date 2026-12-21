local ok, web_devicons = pcall(require, "nvim-web-devicons")
if not ok then
  vim.notify("nvim-tree/nvim-web-devicons not found!")
  return
end

local my_icons = {
  ["inl"] = {
    icon = "",
    color = "#a074c4",
    cterm_color = "140",
    name = "Hpp"
  },
  ["urdf"] = {
    icon = "󰗀",
    color = "#e37933",
    cterm_color = "173",
    name = "Xml",
  },
  ["xodr"] = {
    icon = "󰗀",
    color = "#e37933",
    cterm_color = "173",
    name = "Xml",
  },
  ["launch"] = {
    icon = "󰗀",
    color = "#e37933",
    cterm_color = "173",
    name = "Xml",
  },
  ["rviz"] = {
    icon = "",
    color = "#6d8086",
    cterm_color = "66",
    name = "Yaml",
  },
}

-- 插件只支持精确文件名/扩展名匹配，没有通配能力：
-- 把 Dockerfile.base / Dockerfile.backend 这类名字归一成 Dockerfile 再查询
-- (get_icon_color / get_icon_cterm_color 内部走 get_icon_colors，包这两个即可)
for _, fn in ipairs({ "get_icon", "get_icon_colors" }) do
  local orig = web_devicons[fn]
  web_devicons[fn] = function(name, ext, opts)
    if type(name) == "string" and name:lower():match("^dockerfile%.") then
      name, ext = "dockerfile", nil
    end
    return orig(name, ext, opts)
  end
end

if web_devicons.has_loaded then
  web_devicons.set_icon(my_icons)
else
  web_devicons.setup({ override = my_icons, default = true })
end

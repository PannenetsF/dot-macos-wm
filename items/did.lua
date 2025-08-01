local M = {}

local aid2did = {}
local initialized = false
local initializing = false
local pending_callbacks = {}

-- helper: remove leading/trailing space
local function trim(s)
  return s:match("^%s*(.-)%s*$")
end

-- 初始化函数（只会执行一次）
local function initialize(callback)
  if initialized then
    callback()
    return
  end

  table.insert(pending_callbacks, callback)

  if initializing then return end
  initializing = true

  -- Step 1: 获取显示器信息
  sbar.exec("system_profiler SPDisplaysDataType -json", function(sysprof, code)
    if code ~= 0 then return end

    local displays_section = sysprof["SPDisplaysDataType"] or {}
    if #displays_section == 0 then return end

    local displays = displays_section[1]["spdisplays_ndrvs"] or {}
    local did_to_name = {}
    for i, display in ipairs(displays) do
      local name
      local display_type = display["spdisplays_display_type"]
      name = display["_name"]

      if display_type == "spdisplays_built-in-liquid-retina-xdr"
         or display_type == "spdisplays_built-in" then
        name = "Built-in Retina Display"
      end

      table.insert(did_to_name, name)
    end

    -- Step 2: 获取 Aerospace Monitor 名单
    sbar.exec("aerospace list-monitors --json", function(monitors, mon_code)
      if mon_code ~= 0 then return end

      local name2aid = {}
      for _, m in ipairs(monitors) do
        local name = trim(m["monitor-name"])
        name2aid[name] = m["monitor-id"]
      end

      -- 创建映射表：aid → did
      for did, name in ipairs(did_to_name) do
        local aid = name2aid[name]
        if aid then
          aid2did[aid] = did
        end
      end

      initialized = true
      initializing = false

      -- 执行所有等待中的回调
      for _, cb in ipairs(pending_callbacks) do
        cb()
      end
      pending_callbacks = {}
    end)
  end)
end

-- 异步获取 did：get_did("aid", function(did) ... end)
function M.get_did(aid, callback)
  initialize(function()
    callback(aid2did[aid]t
)
  end)
end

return M

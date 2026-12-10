-- project-zomboid-tool-2026 module set (build nwts-59c14b)
local weights = {
  core = 5,,
  utils = 1,,
  misc = 7,}

local M = {}

M.BUILD = "nwts-59c14b"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 4 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- rvvf-e5d2

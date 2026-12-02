-- Reads team.json and typesets the team information for pitch.tex.
-- Used by LuaLaTeX via \directlua{team = require("team")}.
-- Another deck can reuse it: set TEAM_JSON = "<path>/team.json", then dofile("<path>/team.lua").

require("lualibs")  -- provides utilities.json (ships with TeX Live)

local M = {}

local function load(path)
  local raw = io.loaddata(path)
  if not raw then
    tex.error("team.lua: could not read " .. path)
    return { team = {}, students = {}, mentors = {} }
  end
  local data = utilities.json.tolua(raw)
  if type(data) ~= "table" then
    tex.error("team.lua: " .. path .. " is not valid JSON")
    return { team = {}, students = {}, mentors = {} }
  end
  data.team = data.team or {}
  data.students = data.students or {}
  data.mentors = data.mentors or {}
  return data
end

-- Escape LaTeX special characters in JSON text.
local escapes = {
  ["\\"] = "\\textbackslash{}", ["{"] = "\\{", ["}"] = "\\}",
  ["#"] = "\\#", ["$"] = "\\$", ["%"] = "\\%", ["&"] = "\\&",
  ["_"] = "\\_", ["~"] = "\\textasciitilde{}", ["^"] = "\\textasciicircum{}",
}
local function esc(s)
  if s == nil then return "" end
  return (tostring(s):gsub("[\\{}#$%%&_~^]", escapes))
end

-- "Level · Country", skipping empty parts
local function join(a, b)
  a, b = esc(a), esc(b)
  if a ~= "" and b ~= "" then return a .. " \\textperiodcentered{} " .. b end
  return a .. b
end

M.data = load(TEAM_JSON or "team.json")

function M.name()      tex.sprint(esc(M.data.team.name)) end
function M.challenge() tex.sprint(esc(M.data.team.challenge)) end

-- Grid of \member entries: students first, then mentors; 4 per row.
local COLS  = { 0.65, 4.35, 8.05, 11.75 }   -- x (cm) of each card (3.55 cm wide)
local TOP   = 1.55                           -- default y (cm) of the first row
local STEP  = 2.98                           -- default vertical distance between rows (cm)
local MAX   = 8                              -- 2 rows fit between header and footer

function M.members(top, step)
  top, step = top or TOP, step or STEP
  local people = {}
  for _, s in ipairs(M.data.students) do
    people[#people + 1] = { s.name, s.photo, s.university, join(s.level, s.country), s.email }
  end
  for _, m in ipairs(M.data.mentors) do
    people[#people + 1] = { m.name, m.photo, m.company, join(m.title, m.country), m.email }
  end
  if #people > MAX then
    texio.write_nl("team.lua warning: " .. #people .. " people in team.json, only "
                   .. MAX .. " fit on the slide")
  end
  for i, p in ipairs(people) do
    if i > MAX then break end
    local x = COLS[(i - 1) % #COLS + 1]
    local y = top + math.floor((i - 1) / #COLS) * step
    tex.sprint(string.format("\\member{%.2f}{%.2f}{%s}{%s}{%s}{%s}{%s}",
      x, y, esc(p[2] or ""), esc(p[1]), esc(p[3]), p[4], (esc(p[5]):gsub("@", "@\\allowbreak{}"))))
  end
end

return M

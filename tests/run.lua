-- Nullgate's Hunter Aspects: tests for the buff data and the assignment engine.
-- Run from the repository root:  lua tests/run.lua   (Lua 5.1 or newer)

local source = debug.getinfo(1, "S").source or ""
local script = source:match("^@(.*)$") or "tests/run.lua"
local scriptDir = script:match("^(.*)[/\\][^/\\]*$") or "."
local root = (scriptDir:match("^(.*)[/\\][^/\\]*$") or ".") .. "/NullgatesHunterAspects-Forever/"

local ns = {}
local function Load(file) assert(loadfile(root .. file), "cannot load " .. file)("NullgatesHunterAspects-Forever", ns) end
Load("Data/Buffs.lua")
Load("Engine.lua")
local E = ns.Engine

local checks, failures = 0, 0
local function EQ(got, want, name)
    checks = checks + 1
    if got ~= want then
        failures = failures + 1
        print(string.format("FAIL %s: expected %s, got %s", name, tostring(want), tostring(got)))
    end
end
local function Set(...) local s = {}; for _, v in ipairs({ ... }) do s[v] = true end; return s end
local function Join(list) return table.concat(list or {}, ",") end

EQ(type(ns.BUFF_DATA_BUILD), "string", "the data names its client build")

EQ(#ns.BUFFS, 1, "Trueshot Aura")
EQ(E.Buff("trueshot").single[1][3], 1800, "Trueshot Aura lasts 30 minutes in Forever")
EQ(E.Buff("trueshot").single[1][2], 25, "with a new first rank at level 25")
EQ(ns.ARMORS[1].key, "hawk", "aspects: Hawk first")
local keys = {}
for _, a in ipairs(ns.ARMORS) do keys[#keys + 1] = a.key end
EQ(Join(keys), "hawk,monkey,cheetah,pack,wild,beast,viper", "every aspect, including Viper (new in Forever)")
EQ(ns.ARMORS[1].ranks[1][3], -1, "an aspect lasts until changed")

local T = Set("trueshot")
local plan = E.Assign({ { name = "Hawkeye", known = T, enabled = T }, { name = "Arrow", known = T, enabled = T } }, { "party" })
EQ(Join(plan.Arrow.party) .. "|" .. Join(plan.Hawkeye.party), "trueshot|", "two hunters in the group: one keeps up Trueshot Aura")

local hello = E.EncodeHello({ known = T, enabled = T })
EQ(hello, "H;k=trueshot;e=trueshot", "a hello lists known and switched-on buffs")

print(string.format("%d checks, %d failure(s)", checks, failures))
if failures > 0 then os.exit(1) end

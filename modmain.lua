GLOBAL.setmetatable(env, {__index = function(t, k) return GLOBAL.rawget(GLOBAL, k) end})

local BALATRO_UTIL = require("prefabs/balatro_util")
local REWARDS = require("util/balatro_reward_list")
local drop_cards = GetModConfigData("drop_cards")

local function DebugPrint(sth)
    print("[DEBUG][BalatroModify] "..sth)
end

local function SpawnCardRewards(inst, doer, score, target)
    if drop_cards then
        for i = 1, score do
            local range = 2+math.random()*0.5
            local offset = FindWalkableOffset(target, math.random()*360, range, 16)
            local newx, newy, newz = (target+offset):Get()

            local reward = TheWorld.components.playingcardsmanager:MakePlayingCard(nil, true)
            reward.Transform:SetPosition(newx, newy, newz)

            local fx = SpawnPrefab("die_fx")
            fx.Transform:SetPosition(newx, newy, newz)
            fx.Transform:SetScale(0.5,0.5,0.5)
        end
    end

    --[[
    if score > 5 then
        local range = 2+math.random()*0.5
        local offset = FindWalkableOffset(target, math.random()*360, range, 16)
        local newx, newy, newz = (target+offset):Get()

        local reward = TheWorld.components.playingcardsmanager:MakePlayingCard(nil, true)
        reward.Transform:SetPosition(newx, newy, newz)

        local range = 2+math.random()*0.5
        local offset = FindWalkableOffset(target, math.random()*360, range, 16)
        local newx, newy, newz = (target+offset):Get()

        local record = SpawnPrefab("record")
        record:SetRecord("balatro")
        record.Transform:SetPosition(newx, newy, newz)

        local fx = SpawnPrefab("die_fx")
        fx.Transform:SetPosition(newx, newy, newz)
        fx.Transform:SetScale(0.5,0.5,0.5)
    end
    ]]

    BALATRO_UTIL.SetLightMode_Idle(inst)
    inst.components.activatable.inactive = true
    inst.rewarding = false
end

local function getval(fn, path)
    if fn == nil or type(fn)~="function" then return end
    local val = fn
    local i
    for entry in path:gmatch("[^%.]+") do
        i = 1
        while true do
            local name, value = debug.getupvalue(val, i)
            if name == entry then
                val = value
                break
            elseif name == nil then
                return
            end
            i = i + 1
        end
    end
    return val, i
end

local function setval(fn, name, newfn)
    if fn == nil or type(fn)~="function" then return end
    local i = 1
    while true do
        local k, v = debug.getupvalue(fn, i)
        if k == name then
            break
        elseif k == nil then
            return
        end
        i = i + 1
    end
    debug.setupvalue(fn, i, newfn)
end

AddPrefabPostInit("balatro_machine", function(inst)

    if not TheNet or not TheNet:GetIsServer() then return end
    
    local EndInteraction = getval(inst.ondoerremoved, "EndInteraction")

    local DoDelayedRewards = getval(EndInteraction, "StartRewardsSequence.DoDelayedRewards")

    local SpawnCardRewardSequence = getval(DoDelayedRewards, "SpawnCardRewardSequence")
    
    setval(SpawnCardRewardSequence, "SpawnCardRewards", SpawnCardRewards)

    setval(DoDelayedRewards, "REWARDS", REWARDS)

    setval(EndInteraction, "REWARDS", REWARDS)

end)

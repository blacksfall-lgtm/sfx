-- ============================================================
-- 音效试听器 - Sound Effect Preview Player
-- 支持手机触屏点击播放，分类浏览 95 个音效 + 5 首 BGM
-- ============================================================
require "LuaScripts/Utilities/Sample"
local UI = require("urhox-libs/UI")

-- ============================================================
-- 音效数据定义
-- ============================================================
local categories = {
    {
        name = "关卡开始",
        icon = "🏁",
        color = { 59, 130, 246, 255 },
        items = {
            { name = "史诗号角+风铃", file = "audio/sfx/level_start_1.ogg" },
            { name = "战鼓+号角中世纪", file = "audio/sfx/level_start_2.ogg" },
            { name = "魔法传送门开启", file = "audio/sfx/level_start_3.ogg" },
            { name = "战鼓轰鸣+拔剑", file = "audio/sfx/level_start_4.ogg" },
            { name = "欢快街机倒计时", file = "audio/sfx/level_start_5.ogg" },
        },
    },
    {
        name = "英雄升级",
        icon = "⬆️",
        color = { 234, 179, 8, 255 },
        items = {
            { name = "金色风铃+天使合唱", file = "audio/sfx/hero_levelup_1.ogg" },
            { name = "魔法能量上升水晶", file = "audio/sfx/hero_levelup_2.ogg" },
            { name = "管弦乐冲击光芒", file = "audio/sfx/hero_levelup_3.ogg" },
            { name = "电能爆发超英变身", file = "audio/sfx/hero_levelup_4.ogg" },
            { name = "天界上升神圣光爆", file = "audio/sfx/hero_levelup_5.ogg" },
        },
    },
    {
        name = "英雄上阵",
        icon = "⚔️",
        color = { 239, 68, 68, 255 },
        items = {
            { name = "召唤+落地震击", file = "audio/sfx/hero_deploy_1.ogg" },
            { name = "传送到达+能量爆发", file = "audio/sfx/hero_deploy_2.ogg" },
            { name = "剑气挥斩+战吼", file = "audio/sfx/hero_deploy_3.ogg" },
            { name = "闪电击落+雷鸣", file = "audio/sfx/hero_deploy_4.ogg" },
            { name = "水晶破碎+冲击波", file = "audio/sfx/hero_deploy_5.ogg" },
        },
    },
    {
        name = "小兵升级",
        icon = "🛡️",
        color = { 34, 197, 94, 255 },
        items = {
            { name = "轻快升级提示音", file = "audio/sfx/minion_levelup_1.ogg" },
            { name = "小火花+欢快短曲", file = "audio/sfx/minion_levelup_2.ogg" },
            { name = "魔法泡泡+上升", file = "audio/sfx/minion_levelup_3.ogg" },
            { name = "简短能量脉冲", file = "audio/sfx/minion_levelup_4.ogg" },
            { name = "护甲装备叮+增强", file = "audio/sfx/minion_levelup_5.ogg" },
        },
    },
    {
        name = "破坏道具",
        icon = "💥",
        color = { 249, 115, 22, 255 },
        items = {
            { name = "木箱粉碎+碎片", file = "audio/sfx/destroy_prop_1.ogg" },
            { name = "玻璃瓶碎裂", file = "audio/sfx/destroy_prop_2.ogg" },
            { name = "石墙崩塌+碎石", file = "audio/sfx/destroy_prop_3.ogg" },
            { name = "金属桶爆炸", file = "audio/sfx/destroy_prop_4.ogg" },
            { name = "爆炸桶引爆+火焰", file = "audio/sfx/destroy_prop_5.ogg" },
        },
    },
    {
        name = "英雄技能",
        icon = "✨",
        color = { 168, 85, 247, 255 },
        items = {
            { name = "魔法施放+能量波", file = "audio/sfx/hero_skill_1.ogg" },
            { name = "火焰爆发(火系)", file = "audio/sfx/hero_skill_2.ogg" },
            { name = "冰晶+寒风(冰系)", file = "audio/sfx/hero_skill_3.ogg" },
            { name = "闪电连锁(雷系)", file = "audio/sfx/hero_skill_4.ogg" },
            { name = "神圣光柱+合唱", file = "audio/sfx/hero_skill_5.ogg" },
        },
    },
    {
        name = "奖励关开始",
        icon = "🎁",
        color = { 236, 72, 153, 255 },
        items = {
            { name = "金币雨+庆典号角", file = "audio/sfx/bonus_start_1.ogg" },
            { name = "宝箱开启+金光", file = "audio/sfx/bonus_start_2.ogg" },
            { name = "嘉年华+老虎机铃", file = "audio/sfx/bonus_start_3.ogg" },
            { name = "彩虹闪光+竖琴", file = "audio/sfx/bonus_start_4.ogg" },
            { name = "宝库大门+金币洒", file = "audio/sfx/bonus_start_5.ogg" },
        },
    },
    {
        name = "金币收集",
        icon = "🪙",
        color = { 234, 179, 8, 255 },
        items = {
            { name = "经典街机金币叮", file = "audio/sfx/bonus_coin_1.ogg" },
            { name = "魔法吸收+光芒", file = "audio/sfx/bonus_coin_2.ogg" },
            { name = "水晶金币鸣响", file = "audio/sfx/bonus_coin_3.ogg" },
            { name = "多枚金币连续叮", file = "audio/sfx/bonus_coin_4.ogg" },
            { name = "宝石级+和声环绕", file = "audio/sfx/bonus_coin_5.ogg" },
        },
    },
    {
        name = "火焰车",
        icon = "🔥",
        color = { 239, 68, 68, 255 },
        items = {
            { name = "火焰呼啸+车轮", file = "audio/sfx/fire_cart_1.ogg" },
            { name = "烈焰战车掠过", file = "audio/sfx/fire_cart_2.ogg" },
            { name = "爆炸发射+推进", file = "audio/sfx/fire_cart_3.ogg" },
            { name = "魔法火焰车+奥术", file = "audio/sfx/fire_cart_4.ogg" },
            { name = "燃烧弹撞击+扩散", file = "audio/sfx/fire_cart_5.ogg" },
        },
    },
    {
        name = "连环炮",
        icon = "💣",
        color = { 107, 114, 128, 255 },
        items = {
            { name = "快速连射+连续爆炸", file = "audio/sfx/chain_cannon_1.ogg" },
            { name = "机枪式速射+轰鸣", file = "audio/sfx/chain_cannon_2.ogg" },
            { name = "渐强连续+递增炮击", file = "audio/sfx/chain_cannon_3.ogg" },
            { name = "加特林旋转+重火力", file = "audio/sfx/chain_cannon_4.ogg" },
            { name = "烟花式连环爆裂", file = "audio/sfx/chain_cannon_5.ogg" },
        },
    },
    {
        name = "冰冻车",
        icon = "❄️",
        color = { 56, 189, 248, 255 },
        items = {
            { name = "冰霜扩散+结晶寒风", file = "audio/sfx/ice_cart_1.ogg" },
            { name = "冰面滑行+冰晶生成", file = "audio/sfx/ice_cart_2.ogg" },
            { name = "暴风雪冲击+冰碎片", file = "audio/sfx/ice_cart_3.ogg" },
            { name = "水晶冰车撞击碎裂", file = "audio/sfx/ice_cart_4.ogg" },
            { name = "魔法冰霜+冰冻波", file = "audio/sfx/ice_cart_5.ogg" },
        },
    },
    {
        name = "转盘旋转",
        icon = "🎰",
        color = { 244, 63, 94, 255 },
        items = {
            { name = "滴答渐慢+期待感", file = "audio/sfx/wheel_spin_1.ogg" },
            { name = "轮盘快转+机械减速", file = "audio/sfx/wheel_spin_2.ogg" },
            { name = "综艺节目+节奏减速", file = "audio/sfx/wheel_spin_3.ogg" },
            { name = "魔法幸运轮+光效", file = "audio/sfx/wheel_spin_4.ogg" },
            { name = "嘉年华命运轮+铃声", file = "audio/sfx/wheel_spin_5.ogg" },
        },
    },
    {
        name = "扭蛋开奖",
        icon = "🎊",
        color = { 217, 70, 239, 255 },
        items = {
            { name = "金光爆发+庆祝铃", file = "audio/sfx/gacha_prize_1.ogg" },
            { name = "胶囊裂开+彩虹闪光", file = "audio/sfx/gacha_prize_2.ogg" },
            { name = "老虎机三连+金币雨", file = "audio/sfx/gacha_prize_3.ogg" },
            { name = "传说级揭晓+SSR", file = "audio/sfx/gacha_prize_4.ogg" },
            { name = "宝箱爆开+烟花号角", file = "audio/sfx/gacha_prize_5.ogg" },
        },
    },
    {
        name = "小兵火箭炮",
        icon = "🚀",
        color = { 251, 146, 60, 255 },
        items = {
            { name = "小火箭发射+尾迹", file = "audio/sfx/minion_rocket_1.ogg" },
            { name = "卡通火箭升空+喜感", file = "audio/sfx/minion_rocket_2.ogg" },
            { name = "RPG火箭弹+后坐力", file = "audio/sfx/minion_rocket_3.ogg" },
            { name = "多枚小火箭齐射", file = "audio/sfx/minion_rocket_4.ogg" },
            { name = "肩扛式+锁定+发射", file = "audio/sfx/minion_rocket_5.ogg" },
        },
    },
    {
        name = "Boss死亡",
        icon = "💀",
        color = { 127, 29, 29, 255 },
        items = {
            { name = "巨兽嘶吼+身体崩塌", file = "audio/sfx/boss_death_1.ogg" },
            { name = "怪物解体+冲击波", file = "audio/sfx/boss_death_2.ogg" },
            { name = "暗黑领主尖啸消散", file = "audio/sfx/boss_death_3.ogg" },
            { name = "机械Boss+齿轮飞溅", file = "audio/sfx/boss_death_4.ogg" },
            { name = "龙族Boss+巨体坠落", file = "audio/sfx/boss_death_5.ogg" },
        },
    },
    {
        name = "雕像解锁",
        icon = "🗿",
        color = { 120, 113, 108, 255 },
        items = {
            { name = "古代石像觉醒+魔法", file = "audio/sfx/statue_unlock_1.ogg" },
            { name = "水晶外壳碎裂+光芒", file = "audio/sfx/statue_unlock_2.ogg" },
            { name = "石块崩裂+考古发现", file = "audio/sfx/statue_unlock_3.ogg" },
            { name = "金色石像+天光合唱", file = "audio/sfx/statue_unlock_4.ogg" },
            { name = "符文亮起+封印解除", file = "audio/sfx/statue_unlock_5.ogg" },
        },
    },
    {
        name = "小兵增加",
        icon = "👥",
        color = { 34, 197, 94, 255 },
        items = {
            { name = "快速脚步+增援到达", file = "audio/sfx/minion_increase_1.ogg" },
            { name = "连续弹出+卡通分裂", file = "audio/sfx/minion_increase_2.ogg" },
            { name = "军号+行军靴+新部队", file = "audio/sfx/minion_increase_3.ogg" },
            { name = "召唤阵连续弹出", file = "audio/sfx/minion_increase_4.ogg" },
            { name = "工厂流水线+冲压", file = "audio/sfx/minion_increase_5.ogg" },
        },
    },
    {
        name = "僵尸死亡",
        icon = "🧟",
        color = { 74, 222, 128, 255 },
        items = {
            { name = "僵尸呻吟+肉体坍塌", file = "audio/sfx/zombie_death_1.ogg" },
            { name = "头部爆裂+黏液飞溅", file = "audio/sfx/zombie_death_2.ogg" },
            { name = "化为灰尘+幽灵消散", file = "audio/sfx/zombie_death_3.ogg" },
            { name = "骨骼碎裂+干枯坍塌", file = "audio/sfx/zombie_death_4.ogg" },
            { name = "着火惨叫+烧成灰烬", file = "audio/sfx/zombie_death_5.ogg" },
        },
    },
    {
        name = "主界面BGM",
        icon = "🎵",
        color = { 99, 102, 241, 255 },
        items = {
            { name = "和平王国(管弦+竖琴)", file = "audio/music_1776773023823.ogg" },
            { name = "英雄集结(史诗铜管)", file = "audio/music_1776773137700.ogg" },
            { name = "欢乐行军(卡通俏皮)", file = "audio/music_1776773187862.ogg" },
            { name = "暗黑要塞(哥特神秘)", file = "audio/music_1776773299764.ogg" },
            { name = "街机能量(电子复古)", file = "audio/music_1776773391190.ogg" },
        },
    },
}

-- ============================================================
-- 全局状态
-- ============================================================
---@type Node
local soundNode = nil
---@type SoundSource
local currentSource = nil
local currentPlayingFile = ""
local activeCatIndex = 0  -- 初始为0，确保首次 ShowCategory(1) 不被跳过
local playingButtons = {}   -- file -> button widget mapping
local debugLabel = nil      -- 调试面板标签

-- ============================================================
-- 播放控制
-- ============================================================
local function StopCurrentSound()
    if currentSource then
        currentSource:Stop()
        soundNode:RemoveComponent(currentSource)
        currentSource = nil
    end
    -- 重置上一个按钮的文字
    if playingButtons[currentPlayingFile] then
        local btn = playingButtons[currentPlayingFile]
        btn:SetText(">")
    end
    currentPlayingFile = ""
end

local debugLines = {}
local lastLoadedSound = nil

local function AddDebug(msg)
    table.insert(debugLines, msg)
    if #debugLines > 12 then table.remove(debugLines, 1) end
    log:Write(LOG_INFO, "[DBG] " .. msg)
end

local function PlaySound(filePath, btn)
    debugLines = {}
    AddDebug("Click: " .. filePath)

    -- 如果同一个音效再次点击则停止
    if currentPlayingFile == filePath then
        StopCurrentSound()
        AddDebug("Toggled stop")
        return
    end

    StopCurrentSound()

    local sound = cache:GetResource("Sound", filePath)
    if not sound then
        AddDebug("ERROR: sound nil!")
        return
    end
    AddDebug("Loaded OK, len=" .. string.format("%.2f", sound.length) .. "s")
    AddDebug("compressed=" .. tostring(sound.compressed) .. " freq=" .. string.format("%.0f", sound.frequency))

    -- BGM 用循环播放，音效不循环
    local isBGM = string.find(filePath, "music_") ~= nil
    sound.looped = isBGM
    lastLoadedSound = sound

    -- 每次播放都销毁旧 source，重新创建，避免状态残留
    if currentSource then
        currentSource:Stop()
        soundNode:RemoveComponent(currentSource)
        currentSource = nil
        AddDebug("Removed old source")
    end

    currentSource = soundNode:CreateComponent("SoundSource")
    currentSource.soundType = isBGM and SOUND_MUSIC or SOUND_EFFECT
    currentSource.gain = 1.0
    currentSource.autoRemoveMode = REMOVE_DISABLED  -- 防止引擎自动移除
    AddDebug("Created SoundSource, type=" .. (isBGM and "MUSIC" or "EFFECT"))

    AddDebug("Before Play: isPlaying=" .. tostring(currentSource.playing))
    currentSource:Play(sound)
    AddDebug("After Play: isPlaying=" .. tostring(currentSource.playing))
    currentPlayingFile = filePath

    -- 更新按钮文字
    if btn then
        btn:SetText("||")
        playingButtons[filePath] = btn
    end
end

-- ============================================================
-- UI 构建
-- ============================================================
---@type table
local contentPanel = nil
---@type table[]
local tabButtons = {}

local function CreateSoundItem(item, index, catColor)
    local btn = nil

    local row = UI.Panel {
        width = "100%",
        flexDirection = "row",
        alignItems = "center",
        padding = 4,
        paddingLeft = 12,
        paddingRight = 8,
        gap = 8,
        backgroundColor = { 255, 255, 255, index % 2 == 0 and 8 or 0 },
        borderRadius = 8,
        minHeight = 52,
        children = {
            -- 序号
            UI.Label {
                text = tostring(index),
                fontSize = 13,
                fontColor = { 160, 160, 160, 255 },
                width = 20,
                textAlign = "center",
            },
            -- 名称
            UI.Panel {
                flexGrow = 1,
                flexShrink = 1,
                flexBasis = 0,
                children = {
                    UI.Label {
                        text = item.name,
                        fontSize = 15,
                        fontColor = { 240, 240, 240, 255 },
                        whiteSpace = "normal",
                        wordBreak = "break-word",
                    },
                },
            },
        },
    }

    -- 播放按钮
    btn = UI.Button {
        text = ">",
        width = 44,
        height = 44,
        fontSize = 18,
        textColor = catColor,
        backgroundColor = { 255, 255, 255, 20 },
        hoverBackgroundColor = { 255, 255, 255, 40 },
        pressedBackgroundColor = { 255, 255, 255, 60 },
        borderRadius = 22,
        onClick = function(self)
            PlaySound(item.file, self)
        end,
    }

    row:AddChild(btn)
    return row
end

---@type table
local catListPanel = nil
local ShowCategory  -- 前向声明

local function RebuildCatList()
    if not catListPanel then return end
    catListPanel:RemoveAllChildren()
    for i, cat in ipairs(categories) do
        local isActive = (i == activeCatIndex)
        local bgColor = isActive and cat.color or { 255, 255, 255, 0 }
        local txtColor = isActive and { 255, 255, 255, 255 } or { 180, 180, 180, 255 }
        local tab = UI.Panel {
            width = "100%",
            height = 60,
            backgroundColor = bgColor,
            borderRadius = 8,
            justifyContent = "center",
            alignItems = "center",
            onClick = function(self)
                ShowCategory(i)
            end,
            children = {
                UI.Label {
                    text = cat.icon .. "\n" .. cat.name,
                    fontSize = 11,
                    fontColor = txtColor,
                    textAlign = "center",
                },
            },
        }
        catListPanel:AddChild(tab)
    end
end

ShowCategory = function(catIndex)
    if activeCatIndex == catIndex and contentPanel then return end
    activeCatIndex = catIndex

    -- 重建左侧 Tab 列表以更新选中样式
    RebuildCatList()

    -- 构建右侧内容
    local cat = categories[catIndex]

    local header = UI.Panel {
        width = "100%",
        flexDirection = "row",
        alignItems = "center",
        gap = 8,
        paddingBottom = 8,
        children = {
            UI.Label {
                text = cat.icon .. " " .. cat.name,
                fontSize = 20,
                fontColor = cat.color,
                fontWeight = "bold",
            },
            UI.Label {
                text = "(" .. #cat.items .. " 个变体)",
                fontSize = 13,
                fontColor = { 140, 140, 140, 255 },
            },
        },
    }

    local itemsPanel = UI.Panel {
        width = "100%",
        gap = 4,
    }
    for i, item in ipairs(cat.items) do
        itemsPanel:AddChild(CreateSoundItem(item, i, cat.color))
    end

    local newContent = UI.Panel {
        width = "100%",
        padding = 12,
        gap = 8,
        children = { header, itemsPanel },
    }

    if contentPanel then
        contentPanel:RemoveAllChildren()
        contentPanel:AddChild(newContent)
    end
end

local function BuildUI()
    -- 标题栏
    local titleBar = UI.Panel {
        width = "100%",
        height = 56,
        minHeight = 56,
        backgroundColor = { 20, 20, 30, 255 },
        flexDirection = "row",
        alignItems = "center",
        justifyContent = "center",
        gap = 10,
        paddingLeft = 16,
        paddingRight = 16,
        borderColor = { 60, 60, 80, 255 },
        borderWidth = { bottom = 1 },
        children = {
            UI.Label {
                text = "🎮 音效试听器",
                fontSize = 20,
                fontColor = { 255, 255, 255, 255 },
                fontWeight = "bold",
            },
            UI.Label {
                text = "点击 ▶ 播放 / 再点停止",
                fontSize = 12,
                fontColor = { 130, 130, 150, 255 },
            },
        },
    }

    -- 停止按钮（全局）
    local stopAllBtn = UI.Button {
        text = "⏹ 停止",
        fontSize = 13,
        width = 70,
        height = 32,
        variant = "danger",
        borderRadius = 16,
        onClick = function(self)
            StopCurrentSound()
        end,
    }
    titleBar:AddChild(stopAllBtn)

    -- 左侧分类列表
    catListPanel = UI.Panel {
        width = 70,
        gap = 2,
        padding = 4,
    }

    local leftScroll = UI.ScrollView {
        width = 74,
        flexGrow = 0,
        flexShrink = 0,
        scrollY = true,
        showScrollbar = false,
        backgroundColor = { 15, 15, 25, 255 },
        borderColor = { 50, 50, 70, 255 },
        borderWidth = { right = 1 },
        children = { catListPanel },
    }

    -- 右侧内容区
    contentPanel = UI.ScrollView {
        flexGrow = 1,
        flexShrink = 1,
        flexBasis = 0,
        scrollY = true,
        showScrollbar = true,
        bounces = true,
        backgroundColor = { 22, 22, 35, 255 },
    }

    -- 主体区域
    local body = UI.Panel {
        width = "100%",
        flexGrow = 1,
        flexShrink = 1,
        flexBasis = 0,
        flexDirection = "row",
        overflow = "hidden",
        children = { leftScroll, contentPanel },
    }

    -- 根容器
    local root = UI.Panel {
        width = "100%",
        height = "100%",
        backgroundColor = { 18, 18, 28, 255 },
        children = { titleBar, body },
    }

    -- 调试面板（底部半透明）
    debugLabel = UI.Label {
        text = "Debug: waiting...",
        fontSize = 11,
        fontColor = { 0, 255, 0, 255 },
        width = "100%",
        maxLines = 14,
        lineHeight = 1.3,
    }
    local debugPanel = UI.Panel {
        width = "100%",
        minHeight = 140,
        backgroundColor = { 0, 0, 0, 200 },
        padding = 8,
        borderColor = { 0, 255, 0, 80 },
        borderWidth = { top = 1 },
        children = { debugLabel },
    }

    root:AddChild(debugPanel)
    UI.SetRoot(root)

    -- 默认显示第一个分类
    ShowCategory(1)
end

-- ============================================================
-- 引擎入口
-- ============================================================
function Start()
    SampleStart()

    -- 初始化音频子系统 - 确保各类型主音量为 1.0
    audio:SetMasterGain(SOUND_MASTER, 1.0)
    audio:SetMasterGain(SOUND_EFFECT, 1.0)
    audio:SetMasterGain(SOUND_MUSIC, 0.8)
    log:Write(LOG_INFO, "[SFX] Audio initialized=" .. tostring(audio.initialized) .. " playing=" .. tostring(audio.playing))

    -- 初始化 UI 系统
    UI.Init({
        fonts = {
            { family = "sans", weights = { normal = "Fonts/MiSans-Regular.ttf" } },
        },
        scale = UI.Scale.DEFAULT,
    })

    -- 创建场景（需要 Octree + Viewport 才能让引擎更新场景，SoundSource 才能持续播放）
    scene_ = Scene()
    scene_:CreateComponent("Octree")
    local cameraNode = scene_:CreateChild("Camera")
    local camera = cameraNode:CreateComponent("Camera")
    renderer:SetViewport(0, Viewport:new(scene_, camera))

    soundNode = scene_:CreateChild("SoundPlayer")

    -- 构建 UI
    BuildUI()

    SampleInitMouseMode(MM_FREE)

    SubscribeToEvent("Update", "HandleUpdate")
end

local frameCount = 0
---@param eventType string
---@param eventData UpdateEventData
function HandleUpdate(eventType, eventData)
    if not debugLabel then return end
    frameCount = frameCount + 1
    local lines = {}
    table.insert(lines, "=== Debug [frame " .. frameCount .. "] ===")
    table.insert(lines, "audio.init=" .. tostring(audio.initialized) .. " master=" .. string.format("%.1f", audio:GetMasterGain(SOUND_MASTER)) .. " sfx=" .. string.format("%.1f", audio:GetMasterGain(SOUND_EFFECT)))
    table.insert(lines, "file: " .. (currentPlayingFile ~= "" and currentPlayingFile or "(none)"))

    if currentSource then
        table.insert(lines, "src: YES | play=" .. tostring(currentSource.playing) .. " | gain=" .. string.format("%.1f", currentSource.gain))
        table.insert(lines, "timePos=" .. string.format("%.3f", currentSource.timePosition or 0) .. " | type=" .. tostring(currentSource.soundType) .. " | autoRM=" .. tostring(currentSource.autoRemoveMode))
    else
        table.insert(lines, "src: NO (destroyed or not created)")
    end

    if lastLoadedSound then
        table.insert(lines, "snd: len=" .. string.format("%.2f", lastLoadedSound.length) .. " loop=" .. tostring(lastLoadedSound.looped) .. " comp=" .. tostring(lastLoadedSound.compressed))
    end

    -- 追加事件日志
    for _, l in ipairs(debugLines) do
        table.insert(lines, "> " .. l)
    end

    debugLabel:SetText(table.concat(lines, "\n"))
end

function Stop()
    StopCurrentSound()
    UI.Shutdown()
end

--========================
-- Land Act Facility - Client (conflict-proof)
--========================

-- TUŞ & NOKTALAR
local KEY = 38 -- E
-- DIŞ GİRİŞ (senin verdiğin /vec3)
local exterior = vector3(1864.2, 268.34, 163.92)

-- İÇ LOBİ (Doğru Facility koordinatları)
local interiorSpawn = vector3(483.2006, 4810.5405, -58.9193)
local interiorHeading = 18.05

-- İÇERİDE çıkış marker'ı
local exitPoint = vector3(489.00, 4807.00, -58.90)

-- MESAFE AYARLARI
local drawDistOutside = 30.0
local interactDistOutside = 2.6   -- bir tık daha sıkı
local drawDistInside  = 20.0
local interactDistInside = 1.8

-- INSTANCE (routing bucket)
local FACILITY_BUCKET = 555

-- DURUM
local inFacility = false
local facInteriorId = 0
local debugOn = false

-- === YARDIMCI ===
local function help(text)
    BeginTextCommandDisplayHelp("STRING")
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayHelp(0, false, true, -1)
end

local function tip(msg)
    BeginTextCommandThefeedPost("STRING")
    AddTextComponentSubstringPlayerName(msg)
    EndTextCommandThefeedPostTicker(false, false)
end

local function drawDebug(txt, x, y)
    SetTextFont(0); SetTextProportional(1); SetTextScale(0.3, 0.3)
    SetTextColour(255,255,255,200); SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextEdge(1, 0, 0, 0, 255); SetTextDropShadow()
    SetTextOutline(); SetTextCentre(false)
    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(txt)
    EndTextCommandDisplayText(x or 0.005, y or 0.005)
end

-- BLIP (isteğe bağlı)
CreateThread(function()
    local blip = AddBlipForCoord(exterior.x, exterior.y, exterior.z)
    SetBlipSprite(blip, 590); SetBlipScale(blip, 0.7); SetBlipColour(blip, 3)
    SetBlipAsShortRange(blip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Facility Girişi")
    EndTextCommandSetBlipName(blip)
end)

-- IPL + INTERIOR
local function loadFacility()
    RequestIpl("xm_x17dlc_int_placement")
    RequestIpl("xm_x17dlc_int_placement_interior_0_x17dlc_int_base_ent_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_1_x17dlc_int_base_loop_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_2_x17dlc_int_bse_tun_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_10_x17dlc_int_tun_straight_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_11_x17dlc_int_tun_slope_flat_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_12_x17dlc_int_tun_flat_slope_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_13_x17dlc_int_tun_30d_r_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_14_x17dlc_int_tun_30d_l_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_15_x17dlc_int_tun_straight_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_16_x17dlc_int_tun_straight_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_17_x17dlc_int_tun_slope_flat_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_18_x17dlc_int_tun_slope_flat_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_19_x17dlc_int_tun_flat_slope_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_20_x17dlc_int_tun_flat_slope_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_21_x17dlc_int_tun_30d_r_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_22_x17dlc_int_tun_30d_r_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_23_x17dlc_int_tun_30d_r_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_24_x17dlc_int_tun_30d_r_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_25_x17dlc_int_tun_30d_l_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_26_x17dlc_int_tun_30d_l_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_27_x17dlc_int_tun_30d_l_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_28_x17dlc_int_tun_30d_l_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_29_x17dlc_int_tun_30d_l_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_30_v_apart_midspaz_milo_")
    RequestIpl("xm_x17dlc_int_placement_interior_31_v_studio_lo_milo_")

    -- Interior Id pinle
    local tries = 0
    while tries < 50 do
        facInteriorId = GetInteriorAtCoords(interiorSpawn.x, interiorSpawn.y, interiorSpawn.z)
        if facInteriorId ~= 0 and IsValidInterior(facInteriorId) then
            PinInteriorInMemory(facInteriorId)
            break
        end
        tries = tries + 1
        Wait(100)
    end

    if facInteriorId ~= 0 and IsValidInterior(facInteriorId) then
        EnableInteriorProp(facInteriorId, "set_int_02_decal_01")
        EnableInteriorProp(facInteriorId, "set_int_02_lounge1")
        EnableInteriorProp(facInteriorId, "set_int_02_cannon")
        EnableInteriorProp(facInteriorId, "set_int_02_clutter1")
        EnableInteriorProp(facInteriorId, "set_int_02_crewemblem")
        EnableInteriorProp(facInteriorId, "set_int_02_shell")
        EnableInteriorProp(facInteriorId, "set_int_02_security")
        EnableInteriorProp(facInteriorId, "set_int_02_sleep")
        EnableInteriorProp(facInteriorId, "set_int_02_trophy1")
        EnableInteriorProp(facInteriorId, "set_int_02_paramedic_complete")
        EnableInteriorProp(facInteriorId, "set_Int_02_outfit_paramedic")
        EnableInteriorProp(facInteriorId, "set_Int_02_outfit_serverfarm")

        RefreshInterior(facInteriorId)
    end
end

-- İçeride miyiz? (bayrakla kontrol)
local function isInFacility()
    return inFacility
end

-- === GİRİŞ ===
local function enterFacility()
    DoScreenFadeOut(500)
    while not IsScreenFadedOut() do Wait(0) end

    RequestAnimDict("anim@heists@keycard@")
    while not HasAnimDictLoaded("anim@heists@keycard@") do Wait(0) end
    TaskPlayAnim(PlayerPedId(), "anim@heists@keycard@", "exit", 8.0, -8.0, 800, 0, 0, false, false, false)
    Wait(600)

    loadFacility()

    -- İçerideyken başka scriptlerin prompt'u karışmasın diye bucket'a al
    -- SetEntityRoutingBucket(PlayerPedId(), FACILITY_BUCKET)

    -- Teleport
    SetEntityCoordsNoOffset(PlayerPedId(), interiorSpawn.x, interiorSpawn.y, interiorSpawn.z, false, false, false)
    SetEntityHeading(PlayerPedId(), interiorHeading)
    ClearPedTasksImmediately(PlayerPedId())

    -- Bayrağı YALNIZCA bizim giriş akışından sonra kaldır
    inFacility = true

    DoScreenFadeIn(500)
    tip("Facility'e girdin.")
end

-- === ÇIKIŞ ===
local function exitFacility()
    DoScreenFadeOut(500)
    while not IsScreenFadedOut() do Wait(0) end

    -- Dünya bucket'ı
    -- SetEntityRoutingBucket(PlayerPedId(), 0)

    -- Dışarıya at
    SetEntityCoordsNoOffset(PlayerPedId(), exterior.x, exterior.y, exterior.z, false, false, false)
    ClearPedTasksImmediately(PlayerPedId())

    inFacility = false
    DoScreenFadeIn(500)
    tip("Facility'den çıktın.")
end

-- === ANA DÖNGÜ ===
CreateThread(function()
    loadFacility()
    while true do
        local sleep = 1000
        local ped = PlayerPedId()
        local pcoords = GetEntityCoords(ped)

        -- DEBUG overlay
        if debugOn then
            local pedInt = GetInteriorFromEntity(ped)
            drawDebug(("inFacility: %s | pedInt: %d | distOut: %.2f"):format(tostring(inFacility), pedInt, #(pcoords - exterior)))
        end

        -- DIŞ GİRİŞ PROMPTU:
        -- sadece inFacility FALSE iken, dış dünyada ve dış kapıya yakınsak
        if not isInFacility() then
            local distOut = #(pcoords - exterior)
            -- İç mekânda olma ihtimaline karşı (bazı shell'ler interior=0 döndürür) IsInteriorScene() engeli
            if distOut < drawDistOutside and not IsInteriorScene() then
                sleep = 0
                DrawMarker(1, exterior.x, exterior.y, exterior.z - 1.0, 0.0,0.0,0.0, 0.0,0.0,0.0, 1.4,1.4,0.7, 255,255,255,140, false,true,2, nil,nil,false)
                if distOut < interactDistOutside then
                    help("~INPUT_CONTEXT~ ile Facility'e gir")
                    if IsControlJustPressed(0, KEY) then
                        enterFacility()
                    end
                end
            end
        end

        -- İÇ ÇIKIŞ PROMPTU:
        -- sadece bizim iç akışımız aktifken göster
        if isInFacility() then
            local distIn = #(pcoords - exitPoint)
            if distIn < drawDistInside then
                sleep = 0
                DrawMarker(1, exitPoint.x, exitPoint.y, exitPoint.z - 1.0, 0.0,0.0,0.0, 0.0,0.0,0.0, 1.4,1.4,0.7, 255,255,255,140, false,true,2, nil,nil,false)
                if distIn < interactDistInside then
                    help("~INPUT_CONTEXT~ ile Facility'den çık")
                    if IsControlJustPressed(0, KEY) then
                        exitFacility()
                    end
                end
            end
        end

        Wait(sleep)
    end
end)

-- === KOMUTLAR ===
RegisterCommand("facset", function()
    local p = GetEntityCoords(PlayerPedId())
    exterior = vector3(p.x, p.y, p.z)
    tip(("Facility dış girişi güncellendi: (%.2f, %.2f, %.2f)"):format(p.x, p.y, p.z))
end, false)

RegisterCommand("facenter", function() enterFacility() end, false)
RegisterCommand("facexit",  function() exitFacility()  end, false)

-- Debug toggle
RegisterCommand("facdebug", function()
    debugOn = not debugOn
    tip("facdebug: "..tostring(debugOn))
end, false)

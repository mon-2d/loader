if getgenv().UC_LOADED then return end
getgenv().UC_LOADED = true

local base = "https://api.luarmor.net/files/v4/loaders/"

local byGameId = {
    [1008451066] = "ff0850aeaef1c7f649d5bd3acf995976",
    [6035872082] = "820752256ceb15cff17a05fd607aaf8b",
    [73885730]   = "0158676e88c011020a5b3a5906b9d565",
}

local byPlaceId = {
    [114234929420007] = "27a3877e7273ed8c9cf12d2bd25c0e11",
}

local universal = "5e0225ad1ab8668fb102acc2a4e64bc9"

local id = byPlaceId[game.PlaceId] or byGameId[game.GameId] or universal

local ok, err = pcall(function()
    loadstring(game:HttpGet(base .. id .. ".lua"))()
end)

if not ok then
    getgenv().UC_LOADED = false
    warn("[UC] load failed:", err)
end

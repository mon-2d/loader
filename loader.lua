if getgenv().UC_LOADED then
    return
end
getgenv().UC_LOADED = true

local loaders = "https://api.luarmor.net/files/v4/loaders/"
local id

if game.GameId == 1008451066 then
    id = "ff0850aeaef1c7f649d5bd3acf995976"
elseif game.GameId == 6035872082 then
    id = "820752256ceb15cff17a05fd607aaf8b"
elseif game.PlaceId == 155615604 then
    id = "4e79dc4ab9adddae25279dc271aa9e97"
elseif game.PlaceId == 114234929420007 then
    id = "27a3877e7273ed8c9cf12d2bd25c0e11"
else
    id = "5e0225ad1ab8668fb102acc2a4e64bc9"
end

loadstring(game:HttpGet(loaders .. id .. ".lua"))()

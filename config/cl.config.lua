Client = {}

---@param proximityRange number # radius of range
---@return nil
Client.DrawMarker = function(proximityRange)
    local coords = GetEntityCoords(PlayerPedId())
    ---@diagnostic disable-next-line: missing-parameter
    DrawMarker(28, coords.x, coords.y, coords.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, proximityRange, proximityRange, proximityRange, 255, 0, 0, 30, false, false, 2, nil, nil, false)
end
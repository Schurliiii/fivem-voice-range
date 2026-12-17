local voiceModes = {}
local markerAlpha = 100
local displayTime = 4000 -- Millisekunden
local currentMarkerTime = 0

-- Ein einziger Thread für die Marker-Anzeige
Citizen.CreateThread(function()
    while true do
        if currentMarkerTime > 0 then
            local ped = PlayerPedId()
            local coords = GetEntityCoords(ped)
            
            -- Ground Truth: Native Mumble Proximity
            local proximity = MumbleGetTalkerProximity()
            
            -- Fallback auf State Bag, falls Native nicht liefert
            if not proximity or proximity <= 0.1 then
                local stateProximity = LocalPlayer.state.proximity
                if type(stateProximity) == "number" then
                    proximity = stateProximity
                elseif type(stateProximity) == "table" then
                    -- pma-voice nutzt oft {modeIndex, distance, modeName}
                    proximity = stateProximity[2] or stateProximity.distance or 0.0
                end
            end
            
            -- Letzter Fallback auf Standardwerte
            if not proximity or proximity <= 0.1 then
                proximity = 1.5
            end

            -- Wir vergrößern den Faktor massiv auf * 4.0, da pma-voice oft eine 
            -- deutlich größere Hörweite hat, als die Zahl (Radius) vermuten lässt.
            local size = proximity * 4.0
            
            DrawMarker(
                28,                  -- Type 28 = Sphere
                coords.x, coords.y, coords.z, 
                0.0, 0.0, 0.0, 
                0.0, 0.0, 0.0, 
                size, size, size, 
                255, 0, 0, markerAlpha, 
                false, false, 2, 
                nil, nil, false
            )
            
            currentMarkerTime = currentMarkerTime - (GetFrameTime() * 1000)
            Wait(0)
        else
            Wait(250)
        end
    end
end)

-- Initialisierung der Voice-Modes (falls benötigt)
Citizen.CreateThread(function()
    while not exports['pma-voice'] do Wait(100) end
    -- Wir warten nur, bis pma-voice da ist
end)

-- Event-Handler für Modus-Wechsel
AddEventHandler('pma-voice:setTalkingMode', function(mode)
    -- Timer zurücksetzen/starten
    currentMarkerTime = displayTime
end)
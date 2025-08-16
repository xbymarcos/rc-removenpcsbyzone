Citizen.CreateThread(function()
    while (true) do
        local ms = 1000

        for k, v in ipairs(Config.Zones) do
            if #((GetEntityCoords(PlayerPedId()) - v.coords) < v.radius) then
                ClearAreaOfPeds(v.coords.x, v.coords.y, v.coords.z, v.radius, true)
                ms = 0
            end
        end

        Citizen.Wait(ms)
    end
end)

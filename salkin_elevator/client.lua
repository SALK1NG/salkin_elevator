local ESX = exports["es_extended"]:getSharedObject()

local function openElevatorMenu(elevatorId, currentFloorIndex)
    local elevator = Config.Elevators[elevatorId]
    local options = {}

    for i, floor in ipairs(elevator) do
        -- Man kann nicht in das Stockwerk fahren, in dem man bereits ist
        if i ~= currentFloorIndex then
            table.insert(options, {
                title = floor.label,
                icon = floor.icon,
                onSelect = function()
                    local ped = PlayerPedId()
                    
                    -- Screen Fade Effekt
                    DoScreenFadeOut(500)
                    while not IsScreenFadedOut() do Wait(0) end
                    
                    -- Teleport
                    SetEntityCoords(ped, floor.coords.x, floor.coords.y, floor.coords.z - 1.0, false, false, false, false)
                    SetEntityHeading(ped, floor.heading)
                    
                    Wait(800) -- Kurze Pause im Dunkeln
                    DoScreenFadeIn(500)
                    
                    -- ESX Benachrichtigung
                    ESX.ShowNotification('Fahrstuhl: Angekommen im ' .. floor.label, 'success')
                end
            })
        end
    end

    lib.registerContext({
        id = 'elevator_menu_' .. elevatorId,
        title = 'Fahrstuhl wählen',
        options = options
    })

    lib.showContext('elevator_menu_' .. elevatorId)
end

-- Setup ox_target für jeden Fahrstuhl aus der Config
Citizen.CreateThread(function()
    for elevatorId, floors in pairs(Config.Elevators) do
        for index, floorData in ipairs(floors) do
            
            exports.ox_target:addBoxZone({
                coords = floorData.coords,
                size = floorData.boxSize or vec3(1.0, 1.0, 2.0),
                rotation = floorData.heading,
                debug = false,
                options = {
                    {
                        name = 'elevator_' .. elevatorId .. '_' .. index,
                        icon = 'fa-solid fa-elevator',
                        label = 'Fahrstuhl benutzen (' .. floorData.label .. ')',
                        onSelect = function()
                            openElevatorMenu(elevatorId, index)
                        end
                    }
                }
            })
        end
    end
end)
encounterButtonPos = {61.95, 0.66, -50.88}
encounterButtonRot = {0.08, 89.99, 359.98}
encounterButtonScale = {0.38, 1.00, 0.38}
CardRotation = {0.00, 90.00, 0.00}
playermatId = '699e26'
boardVariablesId = '1b6b2d'
numberFrames = 0
tokenPosition = {61.95, 0.66, -50.88}
--Arkham Encounter/Otherworld Encounter Color/Image URL
playerArkhamEncounter = ''
recoveredTile = ''
playerOtherworldEncounterTypes = ''
playerLocationImageURL = ''
playerEncounterType = ''
buttonGUID = ''
playerFigurineId = ''
Active = false
PerformSetup = false


function onSave()
    local stats = {}
    
    stats.Setup = Setup
    stats.currentGuid = currentGuid
    
    return JSON.encode_pretty(stats)
end

function onLoad(saveState)
    DeclareButtonsLoadStuff()
    Setup = false
    if saveState ~= "" then
        local data = JSON.decode(saveState)
        
        Setup = data.Setup
        currentGuid = data.currentGuid
    end
    
    playerMat = getObjectFromGUID(playermatId)
    
    Setup = playerMat.call('getSetup')
    
    if Setup == true then
        self.createButton(GetEncounterButton_param)
        self.createButton(DelayInvestigatorButton_param)
    end
    
end

function DeclareButtons()
    GetToPlayerMarkerBoardButton_param = {
        click_function = 'ToFigurine',
        function_owner = self,
        label = "Go to Player Marker",
        position = {0.75, 0.15, -0.89},
        scale = {0.6, 0.60, 0.40},
        width = 320,
        height = 10,
        font_size = 25,
        color = {0.7573, 0.7573, 0.7573, 1},
        tooltip = "Go to the Player Marker on Board"
    } 
    
end

--[[ The onUpdate event is called once per frame. --]]
function onUpdate ()
    numberFrames = numberFrames + 1
    if  numberFrames > 360 then
        playerMat = getObjectFromGUID(playermatId)
        
        Setup = playerMat.call('getSetup')
        
        --[[          log("------------------")
        log("Setup? ")
        log(Setup)
        log("Active? ")
        log(Active)
        log("------------------") --]]
        -- Avoiding to create the same buttons every 360 frames        
        if Setup == true  and Active == false then
            --Playermat's Setup has been performed. out status is not active. We shoutl correct
            -- So, we haven't performed our setup
            PerformSetup = true
            Active = true
        else
            --There probably was a change on status and it's not setup. We must perform the same change
            if Setup == false and Active == true then
                PerformSetup = true
                Active = false
            end
        end
        
        if PerformSetup == true then
            PerformSetup = false
            if Active == false then
                currentTile = recoveredTile
                buttonToken = getObjectFromGUID(buttonGUID)
                if buttonToken ~= nil then
                    buttonToken.destruct()
                end
                self.clearButtons()
            else
                
                Sheet = getObjectFromGUID(currentGuid)
                playerFigurineId = Sheet.call('getInvestigatorMarker')
                playerFigurine = getObjectFromGUID(playerFigurineId)
                recoveredTile = playerFigurine.call('getCurrentTile')
                
                if(recoveredTile ~= currentTile) then
                    currentTile = recoveredTile
                    buttonToken = getObjectFromGUID(buttonGUID)
                    if buttonToken ~= nil then
                        buttonToken.destruct()
                    end
                    
                    boardVariables = getObjectFromGUID(boardVariablesId)
                    local locationVariables = boardVariables.call('getLocationDetails', {recoveredTile})
                    
                    playerArkhamEncounter = locationVariables[1]
                    playerOtherworldEncounterTypes = locationVariables[2]
                    playerLocationImageURL = locationVariables[3]
                    
                    --                (pos, rot, sca, sou, sna, img, sta, lock)
                    buttonGUID = SpawnCustomToken(encounterButtonPos, encounterButtonRot, encounterButtonScale, false, false, playerLocationImageURL , false, true)
                    
                    --[[                 local EncounterButton = {
                        click_function = "getEncounter",
                        function_owner = self,
                        label = "Get Encounter",
                        position = {-1.5, 0.300000011920929, -0.4},
                        scale = {0.2, 0.1, 0.7},
                        width = 2000,
                        height = 400,
                        font_size = 400,
                        color = {0.7573, 0.7573, 0.7573, 0},
                        font_color = {0.7573, 0.7573, 0.7573, 0},
                        tooltip = "Get Encounter"
                    } --]]
                    
                    
                    self.clearButtons()
                    self.createButton(GetEncounterButton_param)
                    self.createButton(DelayInvestigatorButton_param)
                    self.createButton(GetToPlayerMarkerBoardButton_param)
                end
            end
            
        end
        
    end
    
end

require("Investigator_Status")
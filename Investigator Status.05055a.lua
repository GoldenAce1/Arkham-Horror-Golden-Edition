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
        self.createButton(GetToPlayerMarkerBoardButton_param)
        self.createButton(GetMonsterButton_param)
        self.createButton(GetOneEncounterButton_param)
    end
    
end

--[[ The onUpdate event is called once per frame. --]]
function onUpdate ()
    numberFrames = numberFrames + 1
    if  numberFrames > 360 then
        playerMat = getObjectFromGUID(playermatId)
        
        Setup = playerMat.call('getSetup')
        
        if Setup == true then
            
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
                playerEncounterType = locationVariables[4]
                
                --                (pos, rot, sca, sou, sna, img, sta, lock)
                buttonGUID = SpawnCustomToken(encounterButtonPos, encounterButtonRot, encounterButtonScale, false, false, playerLocationImageURL , false, true)
                
                -- The Otherworld tokens are sideways...
                if playerEncounterType == 'Otherworld' then
                    local button = getObjectFromGUID(buttonGUID)
                    button.setRotation({0,180,0})
                end

                self.clearButtons()
                
                self.createButton(GetEncounterButton_param)
                self.createButton(DelayInvestigatorButton_param)
                self.createButton(GetToPlayerMarkerBoardButton_param)
                self.createButton(GetMonsterButton_param)
                self.createButton(GetOneEncounterButton_param)
            end
        else
            currentTile = recoveredTile
            buttonToken = getObjectFromGUID(buttonGUID)
            if buttonToken ~= nil then
                buttonToken.destruct()
            end
            self.clearButtons()    
        end
        
    end
    
end

require("Investigator_Status")
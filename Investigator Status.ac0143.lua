encounterButtonPos = {61.95, 0.66, -50.88}
encounterButtonRot = {0.08, 89.99, 359.98}
CardRotation = {0.00, 90.00, 0.00}
playermatId = '699e26'
numberFrames = 0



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
      end

  end

  --[[ The onUpdate event is called once per frame. --]]
function onUpdate ()
    numberFrames = numberFrames + 1
    if  numberFrames > 60 then
        playerMat = getObjectFromGUID(playermatId)
     
        Setup = playerMat.call('getSetup')

        if Setup == true then
            --log(currentGuid)
            --[[ Sheet = getObjectFromGUID(currentGuid)
            playerFigurineId = Sheet.call('getInvestigatorMarker')
            playerFigurine = getObjectFromGUID(playerFigurineId)
            currentTile = playerFigurine.call('getCurrentTile')
            log(currentTile) --]]
        end

    end

end

require("Investigator_Status")
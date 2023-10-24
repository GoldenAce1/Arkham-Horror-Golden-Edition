encounterButtonPos = {61.95, 0.66, -50.88}
encounterButtonRot = {0.08, 89.99, 359.98}
encounterButtonScale = {0.38, 1.00, 0.38}
playermatId = '699e26'
numberFrames = 0
tokenPosition = {61.95, 0.66, -50.88}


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
            Sheet = getObjectFromGUID(currentGuid)
            playerFigurineId = Sheet.call('getInvestigatorMarker')
            playerFigurine = getObjectFromGUID(playerFigurineId)
            recoveredTile = playerFigurine.call('getCurrentTile')
            
            if(recoveredTile ~= currentTile) then
                currentTile = recoveredTile
                encounterButtonImg = 'http://cloud-3.steamusercontent.com/ugc/1749065613217809621/72608002563F144C06DB254D4D91B5A7CF64B01E/'
    --                (pos, rot, sca, sou, sna, img, sta, lock)
                SpawnCustomToken(encounterButtonPos, encounterButtonRot, encounterButtonScale, false, false, encounterButtonImg , false, true)

            end

        end

    end

end

require("Investigator_Status")
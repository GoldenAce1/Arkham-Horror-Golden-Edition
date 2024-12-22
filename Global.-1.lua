--[[ Lua code. See documentation: http://berserk-games.com/knowledgebase/scripting/ --]]
require("vscode/console")

--local SetNotesId = 'eab95f'
--local SetNotesXMLId = '218b75'
local NewSetXMLId = '86377f'
local VisibleToAll = "White|Brown|Red|Orange|Yellow|Green|Teal|Blue|Purple|Pink|Grey|Black"
local VisibleToNone = "Grey|Black"

local players = {}
local nrPlayers = 0
local minimized = false
numberFrames = 0
NumberFramesMythosCount = 0
local onLoadGetMythos = false
local playerLocations = {}

function onSave()
    local state = {}
    
    state.players = players
    state.nrPlayers = nrPlayers
    
    
    return JSON.encode_pretty(state)
end

--[[ The onLoad event is called after the game save finishes loading. --]]
function onLoad(saveState)
    
    self.createButton(ShuffleNorthsideButton)
    self.createButton(ShuffleDowntownButton)
    self.createButton(ShuffleEasttownButton)
    self.createButton(ShuffleMerchantButton)
    self.createButton(ShuffleRivertownButton)
    self.createButton(ShuffleMiskatonicButton)
    self.createButton(ShuffleFrenchButton)
    self.createButton(ShuffleUptownButton)
    self.createButton(ShuffleSouthsideButton)
    
    --FixHandZones()
    
    if saveState ~= "" then
        
        local data = JSON.decode(saveState)
        
        players = data.players
        nrPlayers = data.nrPlayers
        
        if players == nil then
            players = {}
        end
        
        if nrPlayers == nil then
            nrPlayers = 0
        end
        onLoadGetMythos = true
        
        
        
    else
        
        players = {}
        nrPlayers = 0
        onLoadGetMythos = false
    end
    minimized = false
end


--[[ The onUpdate event is called once per frame. --]]
function onUpdate ()
    
    local GlobalVariablesId = '7fc89f'
    local GlobalVariables = getObjectFromGUID(GlobalVariablesId) 
    
    local getisSetupPerformed = GlobalVariables.call('getisSetupPerformed')
    
    
    --[[     if getisSetupPerformed ~= nil then
        if getisSetupPerformed[1] == true then --]]
            numberFrames = numberFrames + 1
            if  numberFrames > 50 then
                NumberFramesMythosCount = NumberFramesMythosCount + 1
                
                --[[                 variableTable = {}
                
                if players == nil then
                    variableTable[1] = {}
                else
                    variableTable[1] = players
                end  
                
                if nrPlayers == nil then
                    variableTable[2] = 0
                else
                    variableTable[2] = nrPlayers
                end 
                
                if NumberFramesMythosCounts == nil then
                    variableTable[3] = 0
                else
                    variableTable[3] = NumberFramesMythosCounts
                end 
                
                if onLoadGetMythos == nil then
                    variableTable[4] = false
                else
                    variableTable[4] = onLoadGetMythos
                end 
                
                if minimized == nil then
                    variableTable[5] = false
                else
                    variableTable[5] = minimized
                end  --]]
                
                local SetNotesXML = getObjectFromGUID(NewSetXMLId)
                
                --Current Phase
                local CurrentPhase = SetNotesXML.call('getCurrentPhase')
                UI.setAttribute("CurrentPhase","Text", CurrentPhase)
                -- # Players
                UI.setAttribute("NrActiveInvestigators","Text", nrPlayers)
                
                -- Investigator List
                if nrPlayers > 0 then
                    local InvestigatorNumber = 1
                    for _,investigatorID in ipairs(players) do
                        local theInvestigator = getObjectFromGUID(investigatorID)
                        
                        UI.setAttribute("AddInvestigator"..InvestigatorNumber,"visibility", VisibleToAll)
                        
                        local InvestigatorName = theInvestigator.getName()
                        local delayed = theInvestigator.call('getDelayedStatus')
                        
                        if delayed == true then
                            InvestigatorName = InvestigatorName .. '<i> (Delayed)</i>'
                        end
                        
                        UI.setAttribute("Investigator"..InvestigatorNumber,"Text", InvestigatorName)
                        
                        local CurrentLocationVariables = SetNotesXML.call('GetLocationInvestigator',theInvestigator)
                        --1 - Location
                        --2 - OW/Arkham
                        --3 - Text Color
                        --4 - List (Otherworld Colors)
                        
                        --Only changes if the investigator changes places
                        if playerLocations[InvestigatorNumber] ~= CurrentLocationVariables[1] then
                            UI.setAttribute("Investigator"..InvestigatorNumber.."Place","Text", CurrentLocationVariables[1])    
                            UI.setAttribute("Investigator"..InvestigatorNumber.."Place","color", CurrentLocationVariables[3])
                            
                            playerLocations[InvestigatorNumber] = CurrentLocationVariables[1]
                            if CurrentLocationVariables[2] == 'Otherworld' then
                                local colorIdent = 1
                                -- 4 iterations max
                                for colorIdent =1, 4,1 do
                                    ColorListItem = CurrentLocationVariables[4][colorIdent] 
                                    if(ColorListItem == nil) then
                                        UI.setAttribute("OWColor"..colorIdent .."Inv"..InvestigatorNumber,"color", "#69696940")
                                        UI.setAttribute("OWColor"..colorIdent .."Inv"..InvestigatorNumber,"fontStyle", "Normal")
                                    else
                                        UI.setAttribute("OWColor"..colorIdent .."Inv"..InvestigatorNumber,"color", ColorListItem)
                                        UI.setAttribute("OWColor"..colorIdent .."Inv"..InvestigatorNumber,"fontStyle", "Bold") 
                                    end
                                end
                            end                                
                        end
                        InvestigatorNumber = InvestigatorNumber + 1
                    end
                end
                
                -- # Doom Tokens
                local CurrentDoomTokens = SetNotesXML.call('GetNumberDoomTokens')
                UI.setAttribute("DoomTokens","Text", CurrentDoomTokens) 
                if CurrentDoomTokens <= 3 then
                    UI.setAttribute("DoomTokens","color", "#346520")
                else
                    if CurrentDoomTokens > 3 and CurrentDoomTokens <= 6 then
                        UI.setAttribute("DoomTokens","color", "#CAC00C")
                    else
                        UI.setAttribute("DoomTokens","color", "#CA2C0C")
                    end
                end
                
                -- # Monsters in Arkham
                local MonstersInArkhamTokens = SetNotesXML.call('GetNumberMonstersInArkham')
                UI.setAttribute("MonstersinArkham","Text", MonstersInArkhamTokens)
                if MonstersInArkhamTokens <= 3 then
                    UI.setAttribute("MonstersinArkham","color", "#346520")
                else
                    if MonstersInArkhamTokens > 3 and MonstersInArkhamTokens <= 6 then
                        UI.setAttribute("MonstersinArkham","color", "#CAC00C")
                    else
                        UI.setAttribute("MonstersinArkham","color", "#CA2C0C")
                    end
                end                
                
                -- # Monsters in Outskirts
                local MonstersInOutskirtsTokens = SetNotesXML.call('GetMonstersInOutskirts')
                UI.setAttribute("MonstersinOutskirts","Text", MonstersInOutskirtsTokens)
                if MonstersInOutskirtsTokens <= 1 then
                    UI.setAttribute("MonstersinOutskirts","color", "#346520")
                else
                    if MonstersInOutskirtsTokens > 1 and MonstersInOutskirtsTokens <= 2 then
                        UI.setAttribute("MonstersinOutskirts","color", "#CAC00C")
                    else
                        UI.setAttribute("MonstersinOutskirts","color", "#CA2C0C")
                    end
                end
                
                -- # Terror Track
                local TerrorStatus = SetNotesXML.call('GetTerrorLevel')
                UI.setAttribute("TerrorLevel","Text", TerrorStatus)
                if TerrorStatus <= 3 then
                    UI.setAttribute("TerrorLevel","color", "#346520")
                else
                    if TerrorStatus > 3 and TerrorStatus <= 6 then
                        UI.setAttribute("TerrorLevel","color", "#CAC00C")
                    else
                        UI.setAttribute("TerrorLevel","color", "#CA2C0C")
                    end
                end                 
                
                -- # Gates
                local NumberGates = SetNotesXML.call('GetNumberGates')
                UI.setAttribute("GatesInArkham","Text", NumberGates)
                if NumberGates <= 3 then
                    UI.setAttribute("GatesInArkham","color", "#346520")
                else
                    if NumberGates > 3 and NumberGates <= 6 then
                        UI.setAttribute("GatesInArkham","color", "#CAC00C")
                    else
                        UI.setAttribute("GatesInArkham","color", "#CA2C0C")
                    end
                end 
                
                local isInnsmouthSet = GlobalVariables.call('isInnsmouthSet')
                local isKingsportSet = GlobalVariables.call('isKingsportSet')
                local isDunwichSet = GlobalVariables.call('isDunwichSet')
                local isPharaohSet = GlobalVariables.call('isPharaohSet')
                
                --Ancient Whispers
                if isPharaohSet == true then
                    UI.setAttribute("AncientWhispers","visibility", VisibleToAll)
                    local AncientWhispersArray = SetNotesXML.call('GetAncientWhipers')
                    UI.setAttribute("AncientWhispers1Place","Text", AncientWhispersArray[1])
                    UI.setAttribute("AncientWhispers1Place","color", AncientWhispersArray[2])
                end
                
                -- # Feds raid Innsmouth Track and Deep ones Rising Track
                if isInnsmouthSet == true then
                    
                    UI.setAttribute("FedsRaidInnsmouthClues","visibility", VisibleToAll)
                    UI.setAttribute("DeepOnesRisingTrack","visibility", VisibleToAll) 
                    
                    local InnsmouthArray = SetNotesXML.call('GetNumberInnsmouthHorror')
                    -- We press the button and it automatically starts searching for
                    -- components that are not on the table
                    
                    if InnsmouthArray ~= nil then
                        UI.setAttribute("FedsRaidInnsmouthCluesNr","Text", InnsmouthArray[1])
                        --Feds raid Innsmouth Track
                        if InnsmouthArray[1] <= 1 then
                            UI.setAttribute("FedsRaidInnsmouthCluesNr","color", "#CA2C0C")
                        else
                            if InnsmouthArray[1] > 1 and InnsmouthArray[1] <= 3 then
                                UI.setAttribute("FedsRaidInnsmouthCluesNr","color", "#CAC00C")
                            else
                                UI.setAttribute("FedsRaidInnsmouthCluesNr","color", "#346520")
                            end
                        end   
                        UI.setAttribute("DeepOnesRisingTrackNr","Text", InnsmouthArray[2])
                        -- Deep ones Rising Track
                        if InnsmouthArray[2] <= 1 then
                            UI.setAttribute("DeepOnesRisingTrackNr","color", "#346520")
                        else
                            if InnsmouthArray[2] > 1 and InnsmouthArray[2] <= 3 then
                                UI.setAttribute("DeepOnesRisingTrackNr","color", "#CAC00C")
                            else
                                UI.setAttribute("DeepOnesRisingTrackNr","color", "#CA2C0C")
                            end
                        end   
                    end
                    
                    
                end                
                -- # Dunwich Horror Tokens
                if isDunwichSet == true then
                    
                    UI.setAttribute("DunwichHorrorTokens","visibility", VisibleToAll)
                    
                    local DunwichTokens = SetNotesXML.call('GetNumberDunwichHorror')
                    -- We press the button and it automatically starts searching for
                    -- components that are not on the table
                    
                    if DunwichTokens ~= nil then
                        UI.setAttribute("DunwichHorrorTokensNr","Text", DunwichTokens)
                        --Feds raid Innsmouth Track
                        if DunwichTokens <= 1 then
                            UI.setAttribute("FedsRaidInnsmouthCluesNr","color", "#CA2C0C")
                        else
                            if DunwichTokens == 2 then
                                UI.setAttribute("FedsRaidInnsmouthCluesNr","color", "#CAC00C")
                            else
                                UI.setAttribute("FedsRaidInnsmouthCluesNr","color", "#346520")
                            end
                        end      
                    end 
                end                 
                
                
                --[[             variableTable[1] = players
                variableTable[2] = nrPlayers
                variableTable[3] = NumberFramesMythosCount
                variableTable[4] = onLoadGetMythos
                variableTable[5] = minimized --]]
                
                
                -- ATTENTION: Never set both SetNotes at once. The onUpdate Function makes it too slow!
                
                -- Old SetNotes
                -- local SetNotes = getObjectFromGUID(SetNotesId)
                -- SetNotes.call('getPlacements',variableTable)
                
                --[[             local SetNotesXML = getObjectFromGUID(SetNotesXMLId)
                SetNotesXML.call('getPlacements',variableTable) --]]
                
                --Making sure it stays as false after the initial load
                onLoadGetMythos = false
                
                numberFrames = 0
                if  NumberFramesMythosCount >= 2 then
                    NumberFramesMythosCount = 0
                end
                --[[         end
            end --]]
        end
    end
    
    function addPlayer(guid)
        nrPlayers = nrPlayers + 1
        players[nrPlayers] = guid
        local investigatorFigurine = getObjectFromGUID(guid)
        if investigatorFigurine ~= nil then
            broadcastToAll("The Investigator ".. investigatorFigurine.getName() .. " is on the case.")
        else
            broadcastToAll("Please remove figurine from the bag.")
        end
    end
    
    function removePlayer(guid)
        for i, player in ipairs(players) do
            if players[i] == guid then
                table.remove(players, i)
                UI.setAttribute("AddInvestigator"..nrPlayers,"visibility", VisibleToNone)
            end
        end
        local investigatorFigurine = getObjectFromGUID(guid)
        if investigatorFigurine ~= nil then
            broadcastToAll("The Investigator ".. getObjectFromGUID(guid).getName() .. " has left the case.")
        end
        
        if nrPlayers > 0 then
            nrPlayers = nrPlayers - 1
        end
    end
    
    -- Make Sure Hand Zones are where they're supposed to be
    function FixHandZones()
        local RotationY = 270
        local Y = 4.55
        
        local playerList = Player.getAvailableColors()
        for _, colour in ipairs(playerList) do
            local pramsOLD = Player[colour].getHandTransform()
            
            if colour == "White" then
                pramsNew = {position={pramsOLD.position.x, Y, pramsOLD.position.z}
                ,rotation={0,RotationY,0}
                ,scale={15.50, 5.40, 0.82}
            }
            Player[colour].setHandTransform(pramsNew, 1)
        elseif colour == "Blue" then
            pramsNew = {position={pramsOLD.position.x, Y, pramsOLD.position.z}
            ,rotation={0,RotawtionY,0}
            ,scale={15.50, 5.40, 0.82}
        }
        Player[colour].setHandTransform(pramsNew, 1)
    elseif colour == "Green" then
        pramsNew = {position={pramsOLD.position.x, Y, pramsOLD.position.z}
        ,rotation={0,RotationY,0}
        ,scale={15.50, 5.40, 0.82}
    }
    Player[colour].setHandTransform(pramsNew, 1)
elseif colour == "Teal" then
    pramsNew = {position={pramsOLD.position.x, Y, pramsOLD.position.z}
    ,rotation={0,RotationY,0}
    ,scale={15.50, 5.40, 0.82}
}
Player[colour].setHandTransform(pramsNew, 1)
else
    pramsNew = {position={pramsOLD.position.x, Y, pramsOLD.position.z}
    ,rotation={0,0,0}
    ,scale={15.50, 5.40, 0.82}
}
Player[colour].setHandTransform(pramsNew, 1)
end
end
end

-- Function to minimize the window
function minimize(player, value, id)
    -- Is the size of the window bigger than its top bar?
    if(tonumber(UI.getAttribute("Window", "Height")) > tonumber(UI.getAttribute("TopBar", "Height"))) then
        UI.setAttribute("Window","OffsetXY", "0 135") -- Offset is set to (Height - Height_of_Top_Bar) /2
        UI.setAttribute("Window", "Height", tonumber(UI.getAttribute("TopBar", "Height")))
    else
        UI.setAttribute("Window","OffsetXY", "0 0")
        UI.setAttribute("Window", "Height", 300)
    end
    minimized = true
end
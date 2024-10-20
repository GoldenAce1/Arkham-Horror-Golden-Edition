local ControlPanelVariables = getObjectFromGUID('bf1ea5')

local SetupVariablesNew = getObjectFromGUID('2a8dee')

function ConanDestroys()

    LurkerSet = ControlPanelVariables.call('isLurkerSet')
    PharaohSet = ControlPanelVariables.call('isPharaohSet')
    GoatSet = ControlPanelVariables.call('isGoatSet')
    YellowSet = ControlPanelVariables.call('isYellowSet')
    InnsmouthSet = ControlPanelVariables.call('isInnsmouthSet')
    KingsportSet = ControlPanelVariables.call('isKingsportSet')
    DunwichSet = ControlPanelVariables.call('isDunwichSet')
    MiskatonicSet = ControlPanelVariables.call('isMiskatonicSet')
    LurkerGateSet = ControlPanelVariables.call('isLurkerGateSet')
    DunwichMonsterOnly = ControlPanelVariables.call('isDunwichMonsterOnly')
    InnsmouthMonsterOnly = ControlPanelVariables.call('isInnsmouthMonsterOnly')
    KingsportMonsterOnly = ControlPanelVariables.call('isKingsportMonsterOnly')
    GoatMonsterOnly = ControlPanelVariables.call('isGoatMonsterOnly')

    if InnsmouthSet == true  or InnsmouthMonsterOnly == true then
        local MonsterBagId = SetupVariablesNew.call('getInnsmouthMonsterBagId')
        local MonsterBag = getObjectFromGUID(MonsterBagId[1])
        MonsterBag.destruct()
        local MaskMonsterBagId = SetupVariablesNew.call('getInnsmouthMaskMonsterBagId')
        local MaskMonsterBag = getObjectFromGUID(MaskMonsterBagId)
        MaskMonsterBag.destruct()
    end

    if KingsportSet == true  or KingsportMonsterOnly == true then
        local MonsterBagId = SetupVariablesNew.call('getKingsportMonsterBagid')
        local MonsterBag = getObjectFromGUID(MonsterBagId[1])
        MonsterBag.destruct()

        local MaskMonsterBagId = SetupVariablesNew.call('getKingsportMaskMonsterBagId')
        local MaskMonsterBag = getObjectFromGUID(MaskMonsterBagId)
        MaskMonsterBag.destruct()

        local KingsportRiftMarkerBagId = SetupVariablesNew.call('getKingsportRiftMarkerBagid')
        local KingsportRiftMarkerBag = getObjectFromGUID(KingsportRiftMarkerBagId[1])
        KingsportRiftMarkerBag.destruct()

        if LurkerGateSet == false and KingsportMonsterOnly == false then
            local GateBagId = SetupVariablesNew.call('getKingsportGateMarkerBagId')
            local GateBag = getObjectFromGUID(GateBagId)
            GateBag.destruct()
        end

        if LurkerGateSet == true and KingsportSet == true then
            local GateBag2Id = SetupVariablesNew.call('getLurkerKingGateMarkerBagId')
            local GateBag2 = getObjectFromGUID(GateBag2Id)
            GateBag2.destruct()
        end
    end

    if DunwichSet == true  or DunwichMonsterOnly == true then
        local MonsterBagId = SetupVariablesNew.call('getDunwichMonsterbagid')
        local MonsterBag = getObjectFromGUID(MonsterBagId[1])
        MonsterBag.destruct()

        local MaskMonsterBagId = SetupVariablesNew.call('getDunwichMaskMonsterBagId')
        local MaskMonsterBag = getObjectFromGUID(MaskMonsterBagId)
        MaskMonsterBag.destruct()

        if LurkerGateSet == false and DunwichMonsterOnly == false then
            local GateBagId = SetupVariablesNew.call('getDunwichGateMarkerBagid')
            local GateBag = getObjectFromGUID(GateBagId[1])
            GateBag.destruct()
        end
        if LurkerGateSet == true and DunwichSet == true then
            local GateBagId = SetupVariablesNew.call('getLurkerDunwGateMarkerBagId')
            local GateBag = getObjectFromGUID(GateBagId[1])
            GateBag.destruct()
        end
    end

    if GoatSet == true or GoatMonsterOnly then
        local MonsterBagId = SetupVariablesNew.call('getGoatMonsterBagId')
        local MonsterBag = getObjectFromGUID(MonsterBagId[1])
        MonsterBag.destruct()
    end

end
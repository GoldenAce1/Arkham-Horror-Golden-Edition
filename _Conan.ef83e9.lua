local GlobalVariablesId = '7fc89f'
GlobalVariables = getObjectFromGUID(GlobalVariablesId)

local SetupVariablesNew = getObjectFromGUID('2a8dee')

function ConanDestroys()
    
    LurkerSet = GlobalVariables.call('isLurkerSet')
    PharaohSet = GlobalVariables.call('isPharaohSet')
    GoatSet = GlobalVariables.call('isGoatSet')
    YellowSet = GlobalVariables.call('isYellowSet')
    InnsmouthSet = GlobalVariables.call('isInnsmouthSet')
    KingsportSet = GlobalVariables.call('isKingsportSet')
    DunwichSet = GlobalVariables.call('isDunwichSet')
    MiskatonicSet = GlobalVariables.call('isMiskatonicSet')
    LurkerGateSet = GlobalVariables.call('isLurkerGateSet')
    DunwichMonsterOnly = GlobalVariables.call('isDunwichMonsterOnly')
    InnsmouthMonsterOnly = GlobalVariables.call('isInnsmouthMonsterOnly')
    KingsportMonsterOnly = GlobalVariables.call('isKingsportMonsterOnly')
    GoatMonsterOnly = GlobalVariables.call('isGoatMonsterOnly')
    
    if InnsmouthSet == true  or InnsmouthMonsterOnly == true then
        local MonsterBagId = SetupVariablesNew.call('getInnsmouthMonsterBagId')
        local MonsterBag = getObjectFromGUID(MonsterBagId[1])
        MonsterBag.destruct()
        local MaskMonsterBagId = SetupVariablesNew.call('getInnsmouthMaskMonsterBagId')
        local MaskMonsterBag = getObjectFromGUID(MaskMonsterBagId)
        MaskMonsterBag.destruct()
    end
    
    if KingsportSet == true then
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

    if KingsportMonsterOnly == true then
        local MonsterBagId = SetupVariablesNew.call('getKingsportMonsterBagid')
        local MonsterBag = getObjectFromGUID(MonsterBagId[1])
        MonsterBag.destruct()
        
        local MaskMonsterBagId = SetupVariablesNew.call('getKingsportMaskMonsterBagId')
        local MaskMonsterBag = getObjectFromGUID(MaskMonsterBagId)
        MaskMonsterBag.destruct()
    end
    
    
    if DunwichSet == true then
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

    if DunwichMonsterOnly == true then
        local MonsterBagId = SetupVariablesNew.call('getDunwichMonsterbagid')
        local MonsterBag = getObjectFromGUID(MonsterBagId[1])
        MonsterBag.destruct()
        
        local MaskMonsterBagId = SetupVariablesNew.call('getDunwichMaskMonsterBagId')
        local MaskMonsterBag = getObjectFromGUID(MaskMonsterBagId)
        MaskMonsterBag.destruct()
    end

    
    if GoatSet == true or GoatMonsterOnly then
        local MonsterBagId = SetupVariablesNew.call('getGoatMonsterBagId')
        local MonsterBag = getObjectFromGUID(MonsterBagId[1])
        MonsterBag.destruct()
    end
    
end
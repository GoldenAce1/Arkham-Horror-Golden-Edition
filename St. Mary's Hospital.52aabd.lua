----#include Location_Tile
currentObjectList = {}
ScriptingZonesExpansions = getObjectFromGUID('70a568')

function onSave()
 local state = {}

 state.currentObjectList = currentObjectList

 return JSON.encode_pretty(state)
end

--[[ The onLoad event is called after the game save finishes loading. --]]
function onLoad(saveState)

  if saveState ~= "" then
    local data = JSON.decode(saveState)

    currentObjectList = data.currentObjectList
  end
end

-- Used as a switch to check if the figurine is in a location
local switch_scr_Zone_locations = {
	["Ye Olde Magick Shoppe"] = function (x) local GUID = 'c8adf2' return GUID end,
	["Woods"] = function (x) local GUID = '2761b1' return GUID end,
	["Historical Society"] = function (x) local GUID = 'edff3f' return GUID end,
	["South Church"] = function (x) local GUID = 'b1c9e9' return GUID end,
	["Ma's Boarding House"] = function (x) local GUID = 'db38b7' return GUID end,
	["Southside Streets"] = function (x) local GUID = 'bef8bb' return GUID end,
	["Uptown Streets"] = function (x) local GUID = 'c7bb37' return GUID end,
	["St. Mary's Hospital"] = function (x) local GUID = '4b9b7d' return GUID end,
	["Administration"] = function (x) local GUID = '5fbc32' return GUID end,
	["Library"] = function (x) local GUID = '7a5923' return GUID end,
	["Science Building"] = function (x) local GUID = '5f02d6' return GUID end,
	["Silver Twilight Lodge"] = function (x) local GUID = '23fe18' return GUID end,
	["The Witch House"] = function (x) local GUID = 'ae8009' return GUID end,
	["French Hill Streets"] = function (x) local GUID = 'ad4f9d' return GUID end,
	["Miskatonic University Streets"] = function (x) local GUID = '776e39' return GUID end,
	["River Docks"] = function (x) local GUID = '90dfea' return GUID end,
	["The Unnamable"] = function (x) local GUID = '75df91' return GUID end,
	["General Store"] = function (x) local GUID = '6f7fd8' return GUID end,
	["Black Cave"] = function (x) local GUID = 'dfbd5a' return GUID end,
	["Graveyard"] = function (x) local GUID = '995dd3' return GUID end,
	["Rivertown Streets"] = function (x) local GUID = '6165e2' return GUID end,
	["Merchant District Streets"] = function (x) local GUID = 'bafc99' return GUID end,
	["Unvisited Isle"] = function (x) local GUID = '9bb07f' return GUID end,
	["Curiositie Shoppe"] = function (x) local GUID = '64c832' return GUID end,
	["Easttown Streets"] = function (x) local GUID = '46c132' return GUID end,
	["Police Station"] = function (x) local GUID = '98b894' return GUID end,
	["Velma's Diner"] = function (x) local GUID = '9af418' return GUID end,
	["Hibb's Roadhouse"] = function (x) local GUID = '2e89d5' return GUID end,
	["Downtown Streets"] = function (x) local GUID = '2cb42f' return GUID end,
	["Northside Streets"] = function (x) local GUID = 'cfdf67' return GUID end,
	["Newspaper"] = function (x) local GUID = '530923' return GUID end,
	["Train Station"] = function (x) local GUID = '15cbb3' return GUID end,
	["Bank of Arkham"] = function (x) local GUID = '282bef' return GUID end,
	["Arkham Asylum"] = function (x) local GUID = '4abaa8' return GUID end,
	["Independence Square"] = function (x) local GUID = '08e727' return GUID end,
	["Falcon Point"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneFalconPointid') return GUID end,
	["Innsmouth Shore Streets"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneInnsmouthShoreid') return GUID end,
	["Marsh Refinery"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneMarshRefineryid') return GUID end,
	["Gilman House Hotel"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneGilmanHouseHotelid') return GUID end,
	["First National Grocery"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneFirstNationalGroceryid') return GUID end,
	["Factory District Streets"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneFactoryDistrictid') return GUID end,
	["Church Green Streets"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneChurchGreenid') return GUID end,
	["Joe Sargent's Bus Service"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneJoeSargentsid') return GUID end,
	["Y'ha-Nthlei"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneYhaNthleiid') return GUID end,
	["Devil Reef"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneDevilReefid') return GUID end,
	["Esoteric Order of Dagon"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneEsotericDagonid') return GUID end,
	["Sawbone Alley"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneSawboneAlleyid') return GUID end,
	["Innsmouth Jail"] = function (x) local GUID = ScriptingZonesExpansions.call('getInnsmouthScrZoneJailid') return GUID end,
	["Darke's Carnival"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneDarkesCarnivalid') return GUID end,
	["Bishop's Brook Bridge"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneBishopBrookeid') return GUID end,
	["Dunwich Village"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneDunwichVillageid') return GUID end,
	["Harney Jones' Shack"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneHarneyJonesShackid') return GUID end,
	["Cold Spring Glen"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneColdSpringid') return GUID end,
	["Village Commons Streets"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneVillageCommonsid') return GUID end,
	["Devil's Hopyard"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneDevilsHopyardid') return GUID end,
	["Blasted Heath Streets"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneBlastedHeathid') return GUID end,
	["Sentinel Hill"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneSentinelHillid') return GUID end,
	["Backwoods Country Streets"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneBackwoodsid') return GUID end,
	["Wizard's Hill"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneWizardsHillid') return GUID end,
	["Whateley Farm"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneWhateleyFarmid') return GUID end,
	["Gardners' Place"] = function (x) local GUID = ScriptingZonesExpansions.call('getDunwichScrZoneGardnersPlaceid') return GUID end,
	["Neil's Curiosity Shop"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneNeilsCuriosityid') return GUID end,
	["The Hall School"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneHallSchoolid') return GUID end,
	["Artists' Colony"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneArtistsColonyid') return GUID end,
	["7th House on the left"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZone7thHouseid') return GUID end,
	["Congregational Hospital"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneCongregationalHospitalid') return GUID end,
	["Central Hill Streets"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneCentralHillid') return GUID end,
	["South Shore Streets"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneSouthShoreid') return GUID end,
	["The Causeway"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneTheCausewayid') return GUID end,
	["Harborside Streets"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneHarborsideid') return GUID end,
	["St. Erasmus's Home"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneStErasmusid') return GUID end,
	["607 Water St"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZone607WaterStreetid') return GUID end,
	["The Rope and Anchor"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneRopeAndAnchorCommonsid') return GUID end,
	["North Point Lighthouse"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneNorthPointLighthouseid') return GUID end,
	["Wireless Station"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneWirelessStationid') return GUID end,
	["Strange High House in The Mist"] = function (x) local GUID = ScriptingZonesExpansions.call('getKingsportScrZoneStrangeHighHouseid') return GUID end,
	["default"] = function (x) local GUID = '' return GUID end
}

function getCurrentObjectList(name)
  local ScriptinsZoneId = Switch_All_Locations({name[1]})
  if ScriptinsZoneId ~= nil then
    local ScriptinsZone = getObjectFromGUID(ScriptinsZoneId)
    local scriptingZoneObjects = ScriptinsZone.getObjects()
      -- Zone.getObjects() returns {Object, ...}
    return scriptingZoneObjects
  else
    return {}
  end

end

function Switch_All_Locations(input)
	if switch_scr_Zone_locations[input[1]] ~= nil then
		local deckId = switch_scr_Zone_locations[input[1]]()
		return deckId
	else
		return ''
	end
end

----#include Location_Tile
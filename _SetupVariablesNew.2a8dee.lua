-- TODO ONSAVE and ONLOAD
--Dunwich_Blasted_Heath_Deck_id
--Dunwich_Horror_Deck_id
--Dunwich_Condition_Deck_id
--Dunwich_Rail_Pass_Deck_id
--Dunwich_Sheldon_Gang_Deck_id
--Dunwich_Backwoods_Deck_id
--Dunwich_Village_Commons_Deck_id
--Kingsport_Captain_Deck_id
--Kingsport_Changed_Deck_id
--Kingsport_Head_Deck_id
--Kingsport_Harborside_Deck_id
--Kingsport_Central_Hill_Deck_id
--Kingsport_South_Shore_Deck_id
-- Kingsport_Rift_Marker_Bag_id
--Innsmouth_Look_Deck_id
--Innsmouth_Factory_Deck_id
--Innsmouth_Shore_Deck_id
--Innsmouth_Church_Deck_id
--Yellow_Acts_Deck_id
--Yellow_Original_Acts_Deck_id
--Yellow_Magical_Effect_Deck_id
-- Goat_Encounters_Deck_id
-- Goat_Membership_Deck_id
-- Goat_Red_Corruption_Deck_id
-- Goat_Green_Corruption_Deck_Id
-- Goat_Monster_Bag_Id

-- Pharaoh_Benefits_Deck_id 
-- Pharaoh_Detriments_Deck_id
-- Pharaoh_Exhibit_Item_Deck_id
-- Pharaoh_Exhibit_Encounter_Deck_Id 
-- Pharaoh_Patrol_Marker_Id
-- Pharaoh_Ancient_Whispers_Token_Id

local PharaohVariables = getObjectFromGUID('43e2a0')
local YellowVariables = getObjectFromGUID('2be879')
local LurkerVariables = getObjectFromGUID('edd1ef')
local KingsportVariables = getObjectFromGUID('00ac75')
local InnsmouthVariables = getObjectFromGUID('5c39a4')
local GoatVariables = getObjectFromGUID('293f5a')
local DunwichVariables = getObjectFromGUID('5932f9')

-- Dunwich Specific Items
local Dunwich_Board_Id = '354605'
local Dunwich_Condition_Deck_id = ''
local Dunwich_Sheldon_Gang_Deck_id = ''
local Dunwich_Rail_Pass_Deck_id = ''
local Dunwich_Blasted_Heath_Deck_id = ''
local Dunwich_Backwoods_Deck_id = ''
local Dunwich_Village_Commons_Deck_id = ''
--check
local Dunwich_Horror_Deck_id = ''
local Dunwich_Horror_Token_id = '9637e5'
local Dunwich_Horror_Monster_id = '2afa8a'
-- local Dunwich_Clue_Deck_id = DunwichVariables.call('getDunwichClueDeckId')
local Dunwich_Monster_bag_id = ''
local Dunwich_Monster_bag_pos = {-106.94, 0.78, 2.60} 
local Dunwich_Gate_Marker_Bag_id = ''
local Dunwich_Gate_Marker_Bag_pos = {-106.74, 0.78, 9.90}
local Dunwich_Gate_Marker_Bag_id = {17.56, 1.01, 33.48}
local Dunwich_Board_rot = {0, 90, 0}
local Dunwich_Board_sca = {6.85, 1.00, 6.85}

local Dunwich_Horror_Deck_pos = {45.92, 0.64, 16.98}
local Dunwich_Horror_Deck_rot = {0, 270, 180}
local Dunwich_Village_Commons_Deck_id = ''
local Dunwich_Village_Commons_Deck_pos = {5.27, 0.73, -32.25}
local Dunwich_Village_Commons_Deck_rot = {0,90,180}
local Dunwich_Backwoods_Deck_id = ''
local Dunwich_Backwoods_Deck_pos = {5.27, 0.72, -36.20}
local Dunwich_Backwoods_Deck_rot = {0,90,180}
local Dunwich_Blasted_Heath_Deck_id = ''
local Dunwich_Blasted_Heath_Deck_pos = {5.35, 0.73, -28.20}
local Dunwich_Blasted_Heath_Deck_rot = {0,90,180}
local Dunwich_Rail_Pass_Deck_pos = {25.27, 0.67, 27.90}
local Dunwich_Rail_Pass_Deck_rot = {0,90,180}
local Dunwich_Sheldon_Gang_Deck_pos = {25.32, 0.65, 20.21}
local Dunwich_Sheldon_Gang_Deck_rot = {0,90,180}
local Dunwich_Condition_Deck_pos = {24.96, 1.01, 24.34}
local Dunwich_Condition_Deck_rot = {0,90,180}
local Dunwich_Horror_Token_rot = {0, 90, 0}
local Dunwich_Horror_Monster_rot = {0, 90, 0}


-- Innsmouth Specific Items
local Innsmouth_Board_Id = InnsmouthVariables.call('getInnsmouthBoardId')
local Innsmouth_Board_rot = {0, 90, 0}
local Innsmouth_Board_sca = {6.85, 1.00, 6.85}
local Innsmouth_Look_Deck_id = ''
local Innsmouth_Factory_Deck_id = ''
local Innsmouth_Shore_Deck_id = ''
local Innsmouth_Church_Deck_id = ''
local Innsmouth_Deep_one_Uprising_Token_id = ''
local Innsmouth_Look_Deck_pos = {39.94, 0.66, 16.99}
local Innsmouth_Factory_Deck_pos = {12.51, 0.71, -36.42}
local Innsmouth_Shore_Deck_pos = {12.49, 0.72, -28.21}
local Innsmouth_Church_Deck_pos = {12.47, 0.72, -32.28}
local Innsmouth_Look_Deck_rot = {0,90,180}
local Innsmouth_Factory_Deck_rot = {0,90,180}
local Innsmouth_Shore_Deck_rot = {0,90,180}
local Innsmouth_Church_Deck_rot = {0,90,180}
local Innsmouth_Deep_one_Uprising_Token_pos = {-22.14, 1.01, 11.5}
local Innsmouth_Deep_one_Uprising_Token_rot = {0, 90, 0}
local Innsmouth_Clue_Tokens_id = ''
local Innsmouth_Clue_Tokens_pos = {-20.01, 1.01, 11.71}
-- local Innsmouth_Clue_Deck_id = InnsmouthVariables.call('getInnsmouthClueDeckId')
local Innsmouth_Monster_bag_id = ''
local Innsmouth_Monster_bag_pos = {-78.13, 1.5, 27.62}

-- Kingsport Specific Items
--decks

local Kingsport_Board_Id = KingsportVariables.call('getKingsportBoardId')
local Kingsport_Board_sca = {6.85, 1.00, 6.85}
local Kingsport_Board_rot = {0, 90, 0}
local Kingsport_Captain_Deck_id = ''
local Kingsport_Captain_Deck_pos = {25.33, 0.62, 16.52}
local Kingsport_Captain_Deck_rot = {0,90,180}
local Kingsport_Changed_Deck_id = ''
local Kingsport_Changed_Deck_pos = {25.28, 0.61, 12.75}
local Kingsport_Changed_Deck_rot = {0,90,180}
local Kingsport_Head_Deck_id = ''
local Kingsport_Harborside_Deck_id = ''
local Kingsport_Central_Hill_Deck_id = ''
local Kingsport_South_Shore_Deck_id = ''

local Kingsport_Head_Deck_pos = {-2.21, 0.74, -28.04}
local Kingsport_Head_Deck_rot = {0,90,180}
local Kingsport_Harborside_Deck_pos = {-1.90, 0.74, -32.06}
local Kingsport_Harborside_Deck_rot = {0,90,180}
local Kingsport_Central_Hill_Deck_pos = {-1.94, 0.73, -40.23}
local Kingsport_Central_Hill_Deck_rot = {0,90,180}
local Kingsport_South_Shore_Deck_pos = {-2.11, 0.74, -36.01}
local Kingsport_South_Shore_Deck_rot = {0,90,180}

local Kingsport_Monster_bag_id = '04872f'
local Kingsport_Monster_bag_pos = {-72.34, 0.53, -18.20}
local Kingsport_Gate_Marker_Bag_id = 'ce1db3'
local Kingsport_Gate_Marker_Bag_pos = {-72.48, 0.53, -18.12}
--Bags
local Kingsport_Rift_Marker_Bag_id = 'a24e13'
local Kingsport_Rift_Marker_Bag_pos = {-72.48, 0.52, -24.87}
local Kingsport_Rift_Progress_Marker_Bag_id = '3151a5'
local Kingsport_Rift_Progress_Marker_Bag_pos = {-72.48, 0.53, -21.74}
local Kingsport_Rift_1 = 'dummy1'
local Kingsport_Rift_2 = 'dummy2'
local Kingsport_Rift_3 = 'dummy3'
local Kingsport_Rift_Progress_Marker_Bag_rot = {0,90,0}

-- The King in Yellow
local Yellow_Acts_Deck_id = ''
local Yellow_Original_Acts_Deck_id = ''
local Yellow_Magical_Effect_Deck_id= ''
local Yellow_Original_Acts_Deck_pos = {3.76, 0.9, 22.03}
local Yellow_Original_Acts_Deck_rot = {0,90,180}
local Yellow_Acts_Deck_pos = {3.60, 0.9, 22.02}
local Yellow_Acts_Deck_rot = {0,90,180}
local Yellow_Magical_Effect_Deck_pos = {25.37, 0.64, 28.46}
local Yellow_Magical_Effect_Deck_rot = {0,90,0}
local Yellow_Placemat_Id = '76b211'
local Yellow_Placemat_Position = {5.57, 0.61, 22.05}
local Yellow_Placemat_Rotation = {0.00, 90.00, 0.00}

local Yellow_Extras_Bag_Id = 'f280ed'

-- The Black Goat of the woods
local Goat_Encounters_Deck_id = ''
local Goat_Membership_Deck_id = ''
local Goat_Red_Corruption_Deck_id = ''
local Goat_Green_Corruption_Deck_Id = ''
local Goat_Monster_Bag_Id = ''
local Goat_Encounters_Deck_pos = {34.86, 0.83, 21.15}
local Goat_Membership_Deck_pos = {25.34, 0.65, 24.10}
local Goat_Red_Corruption_Deck_pos = {30.06, 0.75, 20.61}
local Goat_Green_Corruption_Deck_pos = {30.10, 0.59, 24.23}
local Goat_Monster_Bag_pos = {-88.12, 0.78, -24.50}	
local Goat_Encounters_Deck_rot = {0,90,180}
local Goat_Membership_Deck_rot = {0,90,180}
local Goat_Red_Corruption_Deck_rot = {0,90,180}
local Goat_Green_Corruption_Deck_rot = {0,90,180}
local Goat_Monster_Bag_rot = {0,90,0}


-- The Curse of the Dark Pharaoh
local Pharaoh_Bag_id = '84d18a'
local Pharaoh_Benefits_Deck_id = ''
local Pharaoh_Detriments_Deck_id = ''
local Pharaoh_Exhibit_Item_Deck_id = ''
local Pharaoh_Exhibit_Encounter_Deck_Id = '' 
local Pharaoh_Patrol_Marker_Id = ''
local Pharaoh_Ancient_Whispers_Token_Id = ''
local Pharaoh_Exhibit_Encounter_Deck_pos = {34.93, 0.72, 17.11}
local Pharaoh_Exhibit_Encounter_Deck_rot = {0.08, 90.00, 179.98}
local Pharaoh_Exhibit_Item_Deck_pos = {34.97, 0.58, 13.18}
local Pharaoh_Exhibit_Item_Deck_rot = {0.08, 90.00, 179.98}
local Pharaoh_Detriments_Deck_pos = {30.11, 0.59, 17.15}
local Pharaoh_Benefits_Deck_pos = {30.12, 0.59, 13.30}
local Pharaoh_Detriments_Deck_rot = {0.08, 90.00, 179.98}
local Pharaoh_Benefits_Deck_rot = {0.08, 90.00, 179.98}
local Pharaoh_Patrol_Marker_pos = {26.93, 0.67, 20.18}
local Pharaoh_Ancient_Whispers_Token_pos = {12.07, 2, -14.47}


-- The Lurker at the Threshold
local Lurker_Bag_id = 'fca9fb'

local Lurker_Gate_Marker_Bag_id = ''
local Lurker_Dunw_Gate_Marker_Bag_id = ''
local Lurker_King_Gate_Marker_Bag_id = ''
local Lurker_Gate_Marker_Bag_pos = {-97.62, 0.76, -25.17}
local Lurker_Dunw_Gate_Marker_Bag_pos = {-97.56, 0.76, -20.96}
local Lurker_King_Gate_Marker_Bag_pos = {-97.51, 0.76, -16.41}

-- Board Variables
local Board_Northside_deck_id = '5b4e01'
local Board_Downtown_deck_id = 'ff194f'
local Board_Easttown_deck_id = 'a2f1a3'
local Board_Merchant_deck_id = '7cef3a'
local Board_Rivertown_deck_id = '296cbf'
local Board_Miskatonic_deck_id = '6498d4'
local Board_French_deck_id = '8e5ce3'
local Board_Uptown_deck_id = '90385e'
local Board_Southside_deck_id = '8a77a4'

local Board_Common_deck_id = '1b56d4'
local Board_Unique_deck_id = '3ff256'
local Board_Spells_deck_id = '0a0fff'
local Board_Skills_deck_id = '9e3c21'
local Board_Allies_deck_id = '5a68e6'
-- local Board_Relationship_deck_id = '631c18'
local Board_Relationship_deck_id = '054a22'
local Board_Injury_deck_id = '7f41df'
local Board_Madness_deck_id = '57ea24'
local Board_Bank_Loan_deck_id = 'd01ce3'
local Board_Red_Epic_Battle_deck_id = '19d83a'
local Board_Green_Epic_Battle_deck_id = 'e78b6c'
local Board_Retainer_Deck_Id = '99985f'
local Board_Blessing_Curse_Deck_Id = '9dab84'
local Silver_Twilight_Lodge_Deck_Id = 'c211ef'

local Board_Gate_Bag_id = '8c026b'
local Board_Monster_Bag_id ='f9fe2d'
local Board_Mask_Monster_Bag_Id = '390884'

local Board_Mythos_deck_id = 'c93c23'

local Board_Gate_deck_id = '85633d'
local Board_Gate_deck_Position = {3.63, 0.89, 12.90}
local Board_Gate_Deck_Scripting_Zone_Id = '576baf'

local Board_Gate_Discard_Scripting_zone_Id = '9f59c5'
local Board_Gate_Discard_Position = {3.57, 0.65, 16.43}

local Board_Unused_Gates_Position = {-98.9, 3.49, 59.83}
local Board_Gate_Bag_Position = {8.29, 1.04, 16.06}

local Board_Monster_Bag_Position = {8.30, 1.02, 12.48}

local Board_Common_Item_Discard = {32.23, 0.68, -12.95}
local Board_Unique_Item_Discard = {32.18, 0.68, -6.85}
local Board_Spell_Discard = {32.18, 0.68, -1.02}
local Board_Skill_Discard = {32.18, 0.69, 5.00}
local Board_Ally_Discard = {32.18, 0.69, 10.64}
local Board_Injury_Discard = {32.18, 0.69, 16.32}
local Board_Madness_Discard = {32.18, 0.69, 22.10}

local Board_Bless_Curse_Discard = {20.36, 1.01, 15.50}
local Board_Deputy_Discard = {20.44, 1.01, 18.29}
local Board_Bank_Loan_Discard = {20.45, 1.01, 21.11}
local Board_Changed_Discard = {24.89, 1.01, 12.91}
local Board_Captain_Discard = {24.92, 1.01, 15.58}
local Board_Sheldon_Discard = {24.94, 1.01, 18.30}
local Board_Rail_Pass_Discard = {24.96, 0.60, 21.18}
local Board_Magical_Effect_Discard = {20.60, 1.01, 26.70}
local Board_Silver_Twilight_Lodge_Discard = {20.56, 1.01, 23.91}
local Board_Retainer_Discard = {20.29, 1.01, 12.83}
local Board_Relationship_Discard = {47.86, 1.01, 16.49}
local Pharaoh_Detriments_Discard = {43.77, 1.01, 10.74}
local Pharaoh_Benefits_Discard = {43.80, 1.01, 7.83}
local Goat_Corruption_Discard = {47.97, 0.59, 22.33}
local Pharaoh_Exhibit_Items_Discard = {47.32, 0.67, 10.93}
local Goat_Membership_Discard = {38.26, 1.21, 19.40}
local Board_Mythos_Scale = {1.25, 1.00, 1.25}
local Board_Gate_Scale = {1.25, 1.00, 1.25}
local Board_Common_Scale = {1.25, 1.00, 1.25}
local Board_Unique_Scale = {1.25, 1.00, 1.25}
local Board_Spells_Scale = {1.25, 1.00, 1.25}
local Board_Skills_Scale = {1.25, 1.00, 1.25}
local Board_Allies_Scale = {1.25, 1.00, 1.25}
local Board_Northside_Scale = {1.25, 1.00, 1.25}
local Board_Downtown_Scale = {1.25, 1.00, 1.25}
local Board_Easttown_Scale = {1.25, 1.00, 1.25}
local Board_Merchant_Scale = {1.25, 1.00, 1.25}
local Board_Rivertown_Scale = {1.25, 1.00, 1.25}
local Board_Miskatonic_Scale = {1.25, 1.00, 1.25}
local Board_French_Scale = {1.25, 1.00, 1.25}
local Board_Uptown_Scale = {1.25, 1.00, 1.25}
local Board_Southside_Scale = {1.25, 1.00, 1.25}



local Board_First_Player_Marker = '0714fc'
local Board_Phase_Controller = '5db38d'

-- Board Variables
local Board_Decks_Shuffle = {'5b4e01','ff194f','a2f1a3','7cef3a','296cbf',
'6498d4','8e5ce3','90385e','8a77a4','1b56d4',
'3ff256','0a0fff','9e3c21','5a68e6','054a22',
'7f41df','57ea24','d01ce3','19d83a','e78b6c',
'c93c23','85633d'}

local BoardPositionsDecks = {
    -- x, y, z for each die.
    -- y is the height over the table and setting it to
    -- a number higher than zero will make it fall down
    -- to the board
    [Board_Northside_deck_id] = {37.88, 2.5, -23.01},
    [Board_Downtown_deck_id] = {37.98, 2.5, -19.36},
    [Board_Easttown_deck_id] = {38.05, 2.5, -16.06},
    [Board_Merchant_deck_id] = {37.98, 2.5, -13.02},
    [Board_Rivertown_deck_id] = {37.89, 2.5, -9.87},
    [Board_Miskatonic_deck_id] = {37.97, 2.5, -6.91},
    [Board_French_deck_id] = {37.95, 2.5, -3.84},
    [Board_Uptown_deck_id] = {37.99, 2.5, -0.93},
    [Board_Southside_deck_id] = {38.00, 2.5, 2.13},
    [Board_Common_deck_id] = {32.45, 2.5, -16.06},
    [Board_Unique_deck_id] = {32.49, 2.5, -9.81},
    [Board_Spells_deck_id] = {32.49, 2.5, -3.95},
    [Board_Skills_deck_id] = {32.48, 2.5, 1.89},
    [Board_Allies_deck_id] = {32.33, 2.5, 8.12},
    [Board_Mythos_deck_id] = {15.72, 1.04, 16.34},
    [Board_Gate_deck_id] = {3.63, 0.87, 12.90},
    [Yellow_Acts_Deck_id] = {3.60, 0.9, 22.02},
    --[[   [Yellow_Original_Acts_Deck_id] = {3.60, 0.9, 22.02},
    [Yellow_Magical_Effect_Deck_id] = {20.60, 1, 26.70}, --]]
    
    [Goat_Encounters_Deck_id] = {37.99, 0.97, 24.26},
    [Goat_Membership_Deck_id] = {38.26, 1.21, 19.40},
    [Goat_Red_Corruption_Deck_id] = {47.90, 0.80, 19.33},
    [Goat_Green_Corruption_Deck_Id] = {47.91, 0.97, 22.20},
    [Goat_Monster_Bag_Id] = {20.14, 1.01, 24.27},
    
    [Pharaoh_Benefits_Deck_id] = {43.80, 0.59, 7.83},
    [Pharaoh_Detriments_Deck_id] = {43.77, 0.59, 10.74},
    [Pharaoh_Exhibit_Item_Deck_id] = {37.96, 1.11, 11.07},
    [Pharaoh_Exhibit_Encounter_Deck_Id] = {37.95, 0.97, 7.96},
    [Pharaoh_Patrol_Marker_Id] = {37.93, 0.97, 4.96},
    [Pharaoh_Ancient_Whispers_Token_Id] = {8.44, 1.5, -8.93},
    [Lurker_Gate_Marker_Bag_id] = {20.41, 1.01, 34.83},
    [Lurker_Dunw_Gate_Marker_Bag_id] = {12.09, 1.01, 35.32},
    [Lurker_King_Gate_Marker_Bag_id] = {8.21, 1.01, 34.59}
}

local BoardPositions3Boards = {
    -- x, y, z for each die.
    -- y is the height over the table and setting it to
    -- a number higher than zero will make it fall down
    -- to the board
    [Innsmouth_Board_Id] = {-22.26, 0.69, -7.28},
    --[[   [Innsmouth_Factory_Deck_id] = {47.11, 1.01, -1.09},
    [Innsmouth_Shore_Deck_id] = {47.18, 1.01, 4.85},
    [Innsmouth_Church_Deck_id] = {47.14, 1.01, 2.08},
    [Innsmouth_Look_Deck_id] = {37.98, 1.01, 13.95},
    [Innsmouth_Deep_one_Uprising_Token_id] = {-22.14, 1.01, 11.5}, --]]
    --[Innsmouth_Clue_Tokens_id] = {-20.01, 1.01, 11.71},
    [Innsmouth_Monster_bag_id] = {9.53, 1.01, 30.03},
    [Dunwich_Horror_Token_id] = {-42.71, 0.74, -26.76},
    [Dunwich_Horror_Monster_id] = {-39.51, 0.61, -26.76},
    [Dunwich_Board_Id] =   {-40.39, 0.77, -7.29},
    -- [Dunwich_Clue_Deck_id] = {12.22, 7.5, 21.1},
    [Dunwich_Monster_bag_id] = {18.02, 1.01, 26.8},
    [Kingsport_Board_Id] = {-58.46, 0.80, -7.26},
    [Kingsport_Rift_1] = {-58.64, 0.86, 1.59},
    [Kingsport_Rift_2] = {-55.07, 0.87, 1.58},
    [Kingsport_Rift_3] = {-51.51, 0.89, 1.58},
    --[Kingsport_Captain_Deck_id] = {24.92, 1.01, 15.58},
    --[Kingsport_Changed_Deck_id] = {24.89, 1.01, 12.91},
    --[Kingsport_Head_Deck_id] = {47.06, 1.01, -3.87},
    --[Kingsport_Harborside_Deck_id] = {47.03, 1.01, -6.85},
    --[Kingsport_Central_Hill_Deck_id] = {46.97, 1.01, -13.03},
    --[Kingsport_South_Shore_Deck_id] = {46.96, 1.01, -9.85},
    [Kingsport_Rift_Marker_Bag_id] = {-47.75, 1.02, 12.64},
    -- [Kingsport_Clue_Deck_id] = {12.22, 7.5, 21.1},
    [Kingsport_Monster_bag_id] = {11.84, 1.01, 26.36},
    [Kingsport_Gate_Marker_Bag_id] = {14.8, 1.01, 32.58},
    [Kingsport_Rift_Progress_Marker_Bag_id] = {-43.78, 1.01, 14.63}
} 


local BoardPositionsInnsmouthSolo = {
    -- x, y, z for each die.
    -- y is the height over the table and setting it to
    -- a number higher than zero will make it fall down
    -- to the board
    [Innsmouth_Board_Id] = {-22.26, 0.69, -7.28},
    --[[   [Innsmouth_Factory_Deck_id] = {47.11, 1.01, -1.09},
    [Innsmouth_Shore_Deck_id] = {47.18, 1.01, 4.85},
    [Innsmouth_Church_Deck_id] = {47.14, 1.01, 2.08},
    [Innsmouth_Look_Deck_id] = {37.98, 1.01, 13.95}, --]]
    --[Innsmouth_Deep_one_Uprising_Token_id] = {-22.14, 1.01, 11.5},
    --[Innsmouth_Clue_Tokens_id] = {-20.01, 1.01, 11.71},
    -- [Innsmouth_Monster_bag_id] = {9.53, 1.01, 30.03}
    -- [Innsmouth_Monster_bag_id] = {9.53, 1.01, 30.03},
    -- [Innsmouth_Clue_Deck_id] = {12.22, 5, 21.1}
}
local BoardPositionsDunwichSolo = {
    -- x, y, z for each die.
    -- y is the height over the table and setting it to
    -- a number higher than zero will make it fall down
    -- to the board
    [Dunwich_Board_Id] = {-22.23, 0.77, -7.25},
    [Dunwich_Horror_Token_id] = {-19.07, 0.58, -27.13},
    [Dunwich_Horror_Monster_id] = {-22.08, 0.71, -27.12},
    [Dunwich_Monster_bag_id] = {18.02, 1.01, 26.8}
    
}
local BoardPositionsKingsportSolo = {
    -- x, y, z for each die.
    -- y is the height over the table and setting it to
    -- a number higher than zero will make it fall down
    -- to the board
    [Kingsport_Board_Id] = {-22.30, 0.69, -7.32},
    [Kingsport_Head_Deck_id] = {47.06, 1.01, -3.87},
    [Kingsport_Harborside_Deck_id] = {47.03, 1.01, -6.85},
    [Kingsport_Central_Hill_Deck_id] = {46.97, 1.01, -13.03},
    [Kingsport_South_Shore_Deck_id] = {46.96, 1.01, -9.85},
    [Kingsport_Captain_Deck_id] = {24.92, 1.01, 15.58},
    [Kingsport_Changed_Deck_id] = {24.89, 1.01, 12.91},
    [Kingsport_Rift_Marker_Bag_id] = {-23.64, 1.01, 13.28},
    -- [Kingsport_Clue_Deck_id] = {12.22, 7.5, 21.1},
    [Kingsport_Monster_bag_id] = {11.84, 1.01, 26.36},
    [Kingsport_Gate_Marker_Bag_id] = {14.8, 1.01, 32.58},
    [Kingsport_Rift_Progress_Marker_Bag_id] = {-24.90, 0.47, 14.53},
    [Kingsport_Rift_1] = {-22.50, 0.76, 1.53},
    [Kingsport_Rift_2] = {-18.92, 0.75, 1.52},
    [Kingsport_Rift_3] = {-15.36, 0.75, 1.52}
}
local BoardPositionsKingsportDunwich = {
    -- x, y, z for each die.
    -- y is the height over the table and setting it to
    -- a number higher than zero will make it fall down
    -- to the board
    [Kingsport_Board_Id] = {-22.30, 0.69, -7.32},
    [Kingsport_Head_Deck_id] = {47.06, 1.01, -3.87},
    [Kingsport_Harborside_Deck_id] = {47.03, 1.01, -6.85},
    [Kingsport_Central_Hill_Deck_id] = {46.97, 1.01, -13.03},
    [Kingsport_South_Shore_Deck_id] = {46.96, 1.01, -9.85},
    [Kingsport_Captain_Deck_id] = {24.92, 1.01, 15.58},
    [Kingsport_Changed_Deck_id] = {24.89, 1.01, 12.91},
    [Kingsport_Rift_Marker_Bag_id] = {-23.64, 1.01, 13.28},
    [Kingsport_Rift_Progress_Marker_Bag_id] = {-24.90, 0.47, 14.53},
    [Kingsport_Monster_bag_id] = {11.84, 1.01, 26.36},
    [Kingsport_Gate_Marker_Bag_id] = {14.8, 1.01, 32.58},
    [Kingsport_Rift_1] = {-22.50, 0.76, 1.53},
    [Kingsport_Rift_2] = {-18.92, 0.75, 1.52},
    [Kingsport_Rift_3] = {-15.36, 0.75, 1.52},
    [Dunwich_Horror_Token_id] = {-42.71, 0.74, -26.76},
    [Dunwich_Horror_Monster_id] = {-39.51, 0.61, -26.76},
    [Dunwich_Monster_bag_id] = {18.02, 1.01, 26.8},
    [Dunwich_Board_Id] = {-40.39, 0.77, -7.29}
}
local BoardPositionsInnsmouthKingsport = {
    -- x, y, z for each die.
    -- y is the height over the table and setting it to
    -- a number higher than zero will make it fall down
    -- to the board
    [Innsmouth_Board_Id] = {-22.26, 0.69, -7.28},
    --[[  [Innsmouth_Factory_Deck_id] = {47.11, 1.01, -1.09},
    [Innsmouth_Shore_Deck_id] = {47.18, 1.01, 4.85},
    [Innsmouth_Church_Deck_id] = {47.14, 1.01, 2.08},
    [Innsmouth_Look_Deck_id] = {37.98, 1.01, 13.95}, --]]
    --[Innsmouth_Deep_one_Uprising_Token_id] = {-22.14, 1.01, 11.5},
    --[Innsmouth_Clue_Tokens_id] = {-20.01, 1.01, 11.71},
    -- [Innsmouth_Clue_Deck_id] = {12.22, 5, 21.1},
    -- [Innsmouth_Monster_bag_id] = {9.53, 1.01, 30.03},
    [Kingsport_Board_Id] = {-40.41, 0.72, -7.20},
    [Kingsport_Head_Deck_id] = {47.06, 1.01, -3.87},
    [Kingsport_Harborside_Deck_id] = {47.03, 1.01, -6.85},
    [Kingsport_Central_Hill_Deck_id] = {46.97, 1.01, -13.03},
    [Kingsport_South_Shore_Deck_id] = {46.96, 1.01, -9.85},
    [Kingsport_Captain_Deck_id] = {24.92, 1.01, 15.58},
    [Kingsport_Changed_Deck_id] = {24.89, 1.01, 12.91},
    [Kingsport_Rift_Marker_Bag_id] = {-35.74, 1.01, 12.41},
    [Kingsport_Monster_bag_id] = {11.84, 1.01, 26.36},
    [Kingsport_Gate_Marker_Bag_id] = {14.8, 1.01, 32.58},
    -- [Kingsport_Clue_Deck_id] = {12.22, 7.5, 21.1},
    [Kingsport_Rift_Progress_Marker_Bag_id] = {-41.25, 0.49, 14.52},
    [Kingsport_Rift_1] = {-34.26, 0.82, 3.24},
    [Kingsport_Rift_2] = {-31.51, 0.82, 3.24},
    [Kingsport_Rift_3] = {-28.78, 0.82, 3.24},
}
local BoardPositionsInnsmouthDunwich = {
    -- x, y, z for each die.
    -- y is the height over the table and setting it to
    -- a number higher than zero will make it fall down
    -- to the board
    [Innsmouth_Board_Id] = {-22.26, 0.69, -7.28},
    --[[   [Innsmouth_Factory_Deck_id] = {47.11, 1.01, -1.09},
    [Innsmouth_Shore_Deck_id] = {47.18, 1.01, 4.85},
    [Innsmouth_Church_Deck_id] = {47.14, 1.01, 2.08},
    [Innsmouth_Look_Deck_id] = {37.98, 1.01, 13.95}, --]]
    --[Innsmouth_Deep_one_Uprising_Token_id] = {-22.14, 1.01, 11.5},
    --[Innsmouth_Clue_Tokens_id] = {-20.01, 1.01, 11.71},
    -- [Innsmouth_Clue_Deck_id] = {12.22, 5, 21.1},
    -- [Innsmouth_Monster_bag_id] = {9.53, 1.01, 30.03},
    --[[   [Dunwich_Village_Commons_Deck_id] = {46.99, 1.01, -19.24},
    [Dunwich_Backwoods_Deck_id] = {47.09, 1.01, -22.89},
    [Dunwich_Blasted_Heath_Deck_id] = {46.96, 1.01, -15.98},
    [Dunwich_Rail_Pass_Deck_id] = {24.96, 0.60, 21.18},
    [Dunwich_Sheldon_Gang_Deck_id] = {24.94, 1.01, 18.30},
    [Dunwich_Condition_Deck_id] = {24.96, 1.01, 24.34}, --]]
    -- [Dunwich_Horror_Deck_id] = {43.34, 0.78, 14.37},
    [Dunwich_Horror_Token_id] = {-42.71, 0.74, -26.76},
    [Dunwich_Horror_Monster_id] = {-39.51, 0.61, -26.76},
    -- [Dunwich_Clue_Deck_id] = {12.22, 7.5, 21.1},
    [Dunwich_Monster_bag_id] = {18.02, 1.01, 26.8},
    --[Dunwich_Gate_Marker_Bag_id] = {17.56, 1.01, 33.48},
    [Dunwich_Board_Id] = {-40.39, 0.77, -7.29}
}

local BoardRotation = {
    -- x, y, z for each die.
    -- y is the height over the table and setting it to
    -- a number higher than zero will make it fall down
    -- to the board
    [Innsmouth_Board_Id] = {0.08, 90.00, 359.98},
    [Dunwich_Board_Id] =   {0.08, 90.01, 359.98},
    [Kingsport_Board_Id] = {359.76, 90.01, 359.98}
}

local Arkham_Unstable = {
    --Woods
    {28.23, 0.72, -13.05},
    -- Historical Society
    {28.21, 0.72, -7.24},
    -- Silver Twilight Lodge
    {17.03, 0.74, -4.14},
    -- The Whitch House
    {14.26, 0.75, 0.41},
    -- Science Building
    {12.62, 0.74, -22.99},
    -- The Unnamable
    {8.36, 0.75, -18.03},
    -- Unvisited Isle
    {2.62, 0.76, -23.02},
    -- Black Cave
    {8.31, 0.75, 0.42},
    -- Graveyard
    {4.35, 0.76, 0.33},
    -- Hibb's Roadhouse
    {-6.06, 0.77, -4.72},
    -- Independence Square
    {-11.17, 0.78, -4.84}
}

local Innsmouth_Unstable_Solo = {
    --Devil Reef
    {-28.02, 0.81, 1.87},
    -- Y'ha_Nthlei
    {-20.67, 0.80, 1.74},
    -- Esoteric Order of Dagon
    {-28.29, 0.80, -10.96},
    -- Marsh Refinery
    {-16.82, 0.78, -13.58}
}

local Dunwich_Unstable_Second = {
    -- Whateley Farm
    {-46.91, 0.82, -22.37},
    --Wizards Hill
    {-42.12, 0.82, -21.83},
    --Cold Spring Glen
    {-37.27, 0.81, -22.32},
    -- Gardner's Place
    {-46.93, 0.83, 0.73},
    -- Devil's Hopyard
    {-41.79, 0.82, 0.62}
}

local Dunwich_Unstable_Solo = {
    -- Whateley Farm
    {-28.74, 0.80, -22.33},
    --Wizards Hill
    {-23.96, 0.79, -21.79},
    --Cold Spring Glen
    {-19.10, 0.78, -22.30},
    -- Gardner's Place
    {-28.76, 0.81, 0.76},
    -- Devil's Hopyard
    {-23.63, 0.80, 0.66}
}

local Player_Starting_Position = {
    ['Ma\'s Boarding House'] = {16.83, 1.25, 2.69},
    ['Arkham Asylum'] = {-10.75, 1.25, -5.34},
    ['South Church'] = {21.68, 1.25, 1.18},
    ['Administration'] = {13.13, 1.25, -13.48},
    ['River Docks'] = {4.13, 1.25, -15.68},
    ['Ye Olde Magick Shoppe'] = {22.00, 1.25, -12.86},
    ['Curiositie Shoppe'] = {-4.29, 1.25, -15.67},
    ['Train Station'] = {-11.49, 1.25, -13.27},
    ['St. Mary\'s Hospital'] = {17.77, 1.25, -15.69},
    ['Police Station'] = {-2.73, 1.25, 2.00},
    ['Bank of Arkham'] = {-10.93, 1.25, -9.33},
    ['Velma\'s Diner'] = {-7.27, 1.25, 2.63},
    ['Newspaper'] = {-8.29, 1.25, -15.56},
    ['Library'] = {11.48, 1.25, -9.85},
    ['General Store'] = {5.44, 1.25, -1.84},
    ['Administration'] = {13.13, 1.25, -13.48},
    ['Science Building'] = {8.79, 1.30, -15.66},
    ['The Dreamlands'] = {1.66, 1.34, 7.94}
}

local switch_locations = {
    ["Ye Olde Magick Shoppe"] = function (x) local location = getBoardUptowndeckId() return location end,
    ["Woods"] = function (x) local location = getBoardUptowndeckId() return location end,
    ["Historical Society"] = function (x) local location = getBoardSouthsidedeckId() return location end,
    ["South Church"] = function (x) local location = getBoardSouthsidedeckId() return location end,
    ["Ma's Boarding House"] = function (x) local location = getBoardSouthsidedeckId() return location end,
    ["St. Mary's Hospital"] = function (x) local location = getBoardUptowndeckId() return location end,
    ["Administration"] = function (x) local location = getBoardMiskatonicdeckId() return location end,
    ["Library"] = function (x) local location = getBoardMiskatonicdeckId() return location end,
    ["Science Building"] = function (x) local location = getBoardMiskatonicdeckId() return location end,
    ["Silver Twilight Lodge"] = function (x) local location = getBoardFrenchdeckId() return location end,
    ["The Witch House"] = function (x) local location = getBoardFrenchdeckId() return location end,
    ["River Docks"] = function (x) local location = getBoardMerchantdeckId() return location end,
    ["The Unnamable"] = function (x) local location = getBoardMerchantdeckId() return location end,
    ["General Store"] = function (x) local location = getBoardRivertowndeckId() return location end,
    ["Black Cave"] = function (x) local location = getBoardRivertowndeckId() return location end,
    ["Graveyard"] = function (x) local location = getBoardRivertowndeckId() return location end,
    ["Unvisited Isle"] = function (x) local location = getBoardMerchantdeckId() return location end,
    ["Curiositie Shoppe"] = function (x) local location = getBoardNorthsidedeckId() return location end,
    ["Police Station"] = function (x) local location = getBoardEasttowndeckId() return location end,
    ["Velma's Diner"] = function (x) local location = getBoardEasttowndeckId() return location end,
    ["Hibb's Roadhouse"] = function (x) local location = getBoardEasttowndeckId() return location end,
    ["Newspaper"] = function (x) local location = getBoardNorthsidedeckId() return location end,
    ["Train Station"] = function (x) local location = getBoardNorthsidedeckId() return location end,
    ["Bank of Arkham"] = function (x) local location = getBoardDowntowndeckId() return location end,
    ["Arkham Asylum"] = function (x) local location = getBoardDowntowndeckId() return location end,
    ["Independence Square"] = function (x) local location = getBoardDowntowndeckId() return location end,
    ["Falcon Point"] = function (x) return Innsmouth_Shore_Deck_id end,
    ["Marsh Refinery"] = function (x) return Innsmouth_Factory_Deck_id end,
    ["Gilman House Hotel"] = function (x) return Innsmouth_Factory_Deck_id end,
    ["First National Grocery"] = function (x) return Innsmouth_Factory_Deck_id end,
    ["Y'ha-Nthlei"] = function (x) return Innsmouth_Shore_Deck_id end,
    ["Devil Reef"] = function (x) return Innsmouth_Shore_Deck_id end,
    ["Esoteric Order of Dagon"] = function (x) return Innsmouth_Church_Deck_id end,
    ["Sawbone Alley"] = function (x) return Innsmouth_Church_Deck_id end,
    ["Innsmouth Jail"] = function (x) return Innsmouth_Church_Deck_id end,
    ["Darke's Carnival"] = function (x) return Dunwich_Village_Commons_Deck_id end,
    ["Bishop's Brook Bridge"] = function (x) return Dunwich_Village_Commons_Deck_id end,
    ["Dunwich Village"] = function (x) return Dunwich_Village_Commons_Deck_id end,
    ["Harney Jones' Shack"] = function (x) return Dunwich_Blasted_Heath_Deck_id end,
    ["Cold Spring Glen"] = function (x) return Dunwich_Backwoods_Deck_id end,
    ["Devil's Hopyard"] = function (x) return Dunwich_Blasted_Heath_Deck_id end,
    ["Wizard's Hill"] = function (x) return Dunwich_Backwoods_Deck_id end,
    ["Whateley Farm"] = function (x) return Dunwich_Backwoods_Deck_id end,
    ["Gardners' Place"] = function (x) return Dunwich_Blasted_Heath_Deck_id end,
    ["Neil's Curiosity Shop"] = function (x) return Kingsport_South_Shore_Deck_id end,
    ["The Hall School"] = function (x) return Kingsport_South_Shore_Deck_id end,
    ["Artists' Colony"] = function (x) return Kingsport_South_Shore_Deck_id end,
    ["7th House on the left"] = function (x) return Kingsport_Central_Hill_Deck_id end,
    ["Congregational Hospital"] = function (x) return Kingsport_Central_Hill_Deck_id end,
    ["The Causeway"] = function (x) return Kingsport_Head_Deck_id end,
    ["St. Erasmus's Home"] = function (x) return Kingsport_Central_Hill_Deck_id end,
    ["607 Water St"] = function (x) return Kingsport_Harborside_Deck_id end,
    ["The Rope and Anchor"] = function (x) return Kingsport_Harborside_Deck_id end,
    ["North Point Lighthouse"] = function (x) return Kingsport_Harborside_Deck_id end,
    ["Wireless Station"] = function (x) return Kingsport_Head_Deck_id end,
    ["Strange High House in The Mist"] = function (x) return Kingsport_Head_Deck_id end,
    ["default"] = function (x) return '' end
}

------------------------ get board decks ---------------------------------------
-- Board Variables

--returns the id to whoever calls it
function getBoardNorthsidedeckId()
    return Board_Northside_deck_id
end

function getBoardDowntowndeckId()
    return Board_Downtown_deck_id
end

function getBoardEasttowndeckId()
    return Board_Easttown_deck_id
end

function getBoardMerchantdeckId()
    return Board_Merchant_deck_id
end

function getBoardRivertowndeckId()
    return Board_Rivertown_deck_id
end

function getBoardMiskatonicdeckId()
    return Board_Miskatonic_deck_id
end

function getBoardFrenchdeckId()
    return Board_French_deck_id
end

function getBoardUptowndeckId()
    return Board_Uptown_deck_id
end

function getBoardSouthsidedeckId()
    return Board_Southside_deck_id
end

function getBoardCommondeckId()
    return Board_Common_deck_id
end

function getBoardUniquedeckId()
    return Board_Unique_deck_id
end

function getBoardSpellsdeckId()
    return Board_Spells_deck_id
end

function getBoardSkillsdeckId()
    return Board_Skills_deck_id
end

function getBoardAlliesdeckId()
    return Board_Allies_deck_id
end

function getBoardGateBagId()
    return Board_Gate_Bag_id
end

function getBoardMonsterBagId()
    return Board_Monster_Bag_id
end

function getBoardMaskMonsterBagId()
    return Board_Mask_Monster_Bag_Id
end

function getBoardMythosdeckId()
    return Board_Mythos_deck_id
end

function getBoardGatedeckId()
    return Board_Gate_deck_id
end

function getBoardGatedeckPosition()
    return Board_Gate_deck_Position
end


function getBoardGateDiscardScriptingId()
    return Board_Gate_Discard_Scripting_zone_Id
end

function getBoardGateDeckScriptingZoneId()
    return Board_Gate_Deck_Scripting_Zone_Id
end

function getBoardGateDiscardPosition()
    return Board_Gate_Discard_Position
end

function getBoardUnusedGatesPosition()
    return Board_Unused_Gates_Position
end

function getBoardGateBagPosition()
    return Board_Gate_Bag_Position
end

function getBoardMonsterBagPosition()
    return Board_Monster_Bag_Position
end

function getBoardGreenEpicBattledeckid()
    return Board_Green_Epic_Battle_deck_id
end

function getBoardRedEpicBattledeckid()
    return Board_Red_Epic_Battle_deck_id
end

function getBoardMythosScaledeckid()
    return  Board_Mythos_Scale
end

function getBoardGateScaledeckid()
    return Board_Gate_Scale
end

function getBoardCommonScaledeckid()
    return Board_Common_Scale
end

function getBoardUniqueScaledeckid()
    return Board_Unique_Scale
end

function getBoardSpellsScaledeckid()
    return Board_Spells_Scale
end

function getBoardSkillsScaledeckid()
    return Board_Skills_Scale
end

function getBoardAlliesScaledeckid()
    return Board_Allies_Scale
end

function getBoardNorthsideScaledeckid()
    return Board_Northside_Scale
end

function getBoardDowntownScaledeckid()
    return Board_Downtown_Scale
end

function getBoardEasttownScaledeckid()
    return Board_Easttown_Scale
end

function getBoardMerchantScaledeckid()
    return Board_Merchant_Scale
end

function getBoardRivertownScaledeckid()
    return Board_Rivertown_Scale
end

function getBoardMiskatonicScaledeckid()
    return Board_Miskatonic_Scale
end

function getBoardFrenchScaledeckid()
    return Board_French_Scale
end

function getBoardUptownScaledeckid()
    return Board_Uptown_Scale
end

function getBoardSouthsideScaledeckid()
    return Board_Southside_Scale
end

-------------------------- Expansion-Specific ----------------------------------
function getYellowActsDeckId()
    return Yellow_Acts_Deck_id
end

function getYellowOriginalActsDeckId()
    return Yellow_Original_Acts_Deck_id
end

function getYellowMagicalEffectDeckId()
    return Yellow_Magical_Effect_Deck_id
end

function getGoatEncountersDeckid()
    return Goat_Encounters_Deck_id
end

function getGoatMembershipDeckid()
    return Goat_Membership_Deck_id
end

function getGoatRedCorruptionDeckid()
    return Goat_Red_Corruption_Deck_id
end

function getGoatGreenCorruptionDeckId()
    return Goat_Green_Corruption_Deck_Id
end

function getGoatMonsterBagId()
    return Goat_Monster_Bag_Id
end


-------------------------- Board-Specific ----------------------------------
function getBoardRotation(id)
    return BoardRotation[id[1]]
end


-------------------------- Expansion-Specific ----------------------------------
------------------------ get board decks ---------------------------------------

--Returns a vector with the placing positions for the object id given
function getBoardPositionsDecksById(id)
    return BoardPositionsDecks[id[1]]
end
--Returns a vector with the placing positions for the object id given
function getBoardPositionsInnsmouthSoloById(id)
    return BoardPositionsInnsmouthSolo[id[1]]
end
--Returns a vector with the placing positions for the object id given
function getBoardPositionsDunwichSoloById(id)
    return BoardPositionsDunwichSolo[id[1]]
end
--Returns a vector with the placing positions for the object id given
function getBoardPositionsKingsportSoloById(id)
    return BoardPositionsKingsportSolo[id[1]]
end
--Returns a vector with the placing positions for the object id given
function getBoardPositionsKingsportDunwichById(id)
    return BoardPositionsKingsportDunwich[id[1]]
end
--Returns a vector with the placing positions for the object id given
function getBoardPositionsInnsmouthKingsportById(id)
    return BoardPositionsInnsmouthKingsport[id[1]]
end
--Returns a vector with the placing positions for the object id given
function getBoardPositionsInnsmouthDunwichById(id)
    return BoardPositionsInnsmouthDunwich[id[1]]
end
--Returns a vector with the placing positions for the object id given
function getBoardPositions3BoardsById(id)
    return BoardPositions3Boards[id[1]]
end

function getBoardDecksShuffle()
    return Board_Decks_Shuffle
end

function getArkhamUnstable()
    return Arkham_Unstable
end

function getDunwichUnstableSolo()
    return Dunwich_Unstable_Solo
end

function getDunwichUnstableSecond()
    return Dunwich_Unstable_Second
end

function getInnsmouthUnstable()
    return Innsmouth_Unstable_Solo
end

function getInnsmouthLookDeckid()
    return Innsmouth_Look_Deck_id
end

function getInnsmouthLookDeckpos()
    return Innsmouth_Look_Deck_pos
end

function getInnsmouthLookDeckrot()
    return Innsmouth_Look_Deck_rot
end

function getInnsmouthFactoryDeckid()
    return Innsmouth_Factory_Deck_id
end

function getInnsmouthFactoryDeckpos()
    return Innsmouth_Factory_Deck_pos
end

function getInnsmouthFactoryDeckrot()
    return Innsmouth_Factory_Deck_rot
end

function getInnsmouthShoreDeckid()
    return Innsmouth_Shore_Deck_id
end

function getInnsmouthShoreDeckpos()
    return Innsmouth_Shore_Deck_pos
end

function getInnsmouthShoreDeckrot()
    return Innsmouth_Shore_Deck_rot
end

function getInnsmouthChurchDeckid()
    return Innsmouth_Church_Deck_id
end

function getInnsmouthChurchDeckpos()
    return Innsmouth_Church_Deck_pos
end

function getInnsmouthChurchDeckrot()
    return Innsmouth_Church_Deck_rot
end

function getInnsmouthDeeponeUprisingTokenpos()
    return Innsmouth_Deep_one_Uprising_Token_pos
end

function getInnsmouthDeeponeUprisingTokenrot()
    return Innsmouth_Church_Deck_rot
end

function getInnsmouthMonsterbagpos()
    return Innsmouth_Monster_bag_pos
end

function getInnsmouthBoardRot()
    return Innsmouth_Board_rot
end

function getInnsmouthBoardSca()
    return Innsmouth_Board_sca
end

function getInnsmouthClueTokenPos()
    return Innsmouth_Clue_Tokens_pos
end

function getDunwichGateMarkerBagid()
    return Dunwich_Gate_Marker_Bag_id
end

function getDunwichHorrorDeckid()
    return Dunwich_Horror_Deck_id
end

function getDunwichHorrorDeckPos()
    return Dunwich_Horror_Deck_pos
end

function getDunwichHorrorDeckDeckRot()
    return Dunwich_Horror_Deck_rot
end

function getDunwichVillageCommonsDeckId()
    return Dunwich_Village_Commons_Deck_id
end

function getDunwichVillageCommonsDeckPos()
    return Dunwich_Village_Commons_Deck_pos
end

function getDunwichVillageCommonsDeckRot()
    return Dunwich_Village_Commons_Deck_rot
end

function getDunwichBackwoodsDeckId()
    return Dunwich_Backwoods_Deck_id 
end

function getDunwichBackwoodsDeckPos()
    return Dunwich_Backwoods_Deck_pos
end

function getDunwichBackwoodsDeckRot()
    return Dunwich_Backwoods_Deck_rot
end

function getDunwichBlastedHeathDeckId()
    return Dunwich_Blasted_Heath_Deck_id
end

function getDunwichBlastedHeathDeckPos()
    return Dunwich_Blasted_Heath_Deck_pos
end

function getDunwichBlastedHeathDeckRot()
    return Dunwich_Blasted_Heath_Deck_rot
end

function getDunwichRailPassDeckId()
    return Dunwich_Rail_Pass_Deck_id
end

function getDunwichRailPassDeckPos()
    return Dunwich_Rail_Pass_Deck_pos
end

function getDunwichRailPassDeckRot()
    return Dunwich_Rail_Pass_Deck_rot
end

function getDunwichSheldonGangDeckId()
    return Dunwich_Sheldon_Gang_Deck_id
end

function getDunwichSheldonGangDeckPos()
    return Dunwich_Sheldon_Gang_Deck_pos
end

function getDunwichSheldonGangDeckRot()
    return Dunwich_Sheldon_Gang_Deck_rot
end

function getDunwichConditionDeckId()
    return Dunwich_Condition_Deck_id
end

function getDunwichConditionDeckPos()
    return Dunwich_Condition_Deck_pos
end

function getDunwichConditionDeckRot()
    return Dunwich_Condition_Deck_rot
end

function getDunwichBoardRot()
    return Dunwich_Board_rot
end

function getDunwichBoardSca()
    return Dunwich_Board_sca
end

function getDunwichHorrorTokenRotation()
    return Dunwich_Horror_Token_rot
end

function getDunwichHorrorMonsterRotation()
    return Dunwich_Horror_Monster_rot
end

function getDunwichMonsterbagid()
    return Dunwich_Monster_bag_id
end

function getDunwichGateMarkerBagid()
    return Dunwich_Gate_Marker_Bag_id
end

function getDunwichMonsterbagpos()
    return Dunwich_Monster_bag_pos
end

function getDunwichGateMarkerBagpos()
    return Dunwich_Gate_Marker_Bag_pos
end

function getDunwichHorrorMonsterid()
    return Dunwich_Horror_Monster_id
end

-- Kingsport

function getKingsportCaptainDeckPosition()
    return Kingsport_Captain_Deck_pos
end

function getKingsportCaptainDeckRotation()
    return Kingsport_Captain_Deck_rot
end

function getKingsportChangedDeckPosition()
    return Kingsport_Changed_Deck_pos
end

function getKingsportChangedDeckRotation()
    return Kingsport_Changed_Deck_rot
end

function getKingsportHeadDeckPosition()
    return Kingsport_Head_Deck_pos
end

function getKingsportHeadDeckRotation()
    return Kingsport_Head_Deck_rot
end

function getKingsportHarborsideDeckPosition()
    return Kingsport_Harborside_Deck_pos
end

function getKingsportHarborsideDeckRotation()
    return Kingsport_Harborside_Deck_rot
end

function getKingsportCentralHillDeckPosition()
    return Kingsport_Central_Hill_Deck_pos
end

function getKingsportCentralHillDeckRotation()
    return Kingsport_Central_Hill_Deck_rot
end

function getKingsportSouthShoreDeckPosition()
    return Kingsport_South_Shore_Deck_pos
end

function getKingsportSouthShoreDeckRotation()
    return Kingsport_South_Shore_Deck_rot
end

function getKingsportRiftProgressMarkerRotation()
    return Kingsport_Rift_Progress_Marker_Bag_rot
end

function getKingsportBoardScale()
    return Kingsport_Board_sca
end

function getKingsportBoardRotation()
    return Kingsport_Board_rot
end

function getKingsportRiftMarkerBagid()
    return Kingsport_Rift_Marker_Bag_id
end

function getKingsportRiftMarkerBagpos()
    return Kingsport_Rift_Marker_Bag_pos
end

function getKingsportMonsterBagid()
    return Kingsport_Monster_bag_id
end

function getKingsportMonsterbagpos()
    return Kingsport_Monster_bag_pos
end

function getKingsportGateMarkerBagpos()
    return Kingsport_Gate_Marker_Bag_pos
end

------------------------------ Kingsport Rifts ---------------------------------
--Returns a vector with the placing positions for the object id given
function getKingsportRift1()
    return Kingsport_Rift_1
end

function getKingsportRift2()
    return Kingsport_Rift_2
end

function getKingsportRift3()
    return Kingsport_Rift_3
end

-- Yellow
function getYellowMagicalEffectDeckpos()
    return Yellow_Magical_Effect_Deck_pos
end

function getYellowMagicalEffectDeckid()
    return Yellow_Magical_Effect_Deck_id
end

function getYellowMagicalEffectDeckrot()
    return Yellow_Acts_Deck_rot
end

function getYellowMagicalEffectDeckpos()
    return Yellow_Magical_Effect_Deck_pos
end

function getYellowActsDeckid()
    return Yellow_Acts_Deck_id
end

function getYellowActsDeckrot()
    return Yellow_Acts_Deck_rot
end

function getYellowActsDeckpos()
    return Yellow_Magical_Effect_Deck_pos
end

function getYellowOriginalActsDeckid()
    return Yellow_Original_Acts_Deck_id
end

function getYellowOriginalActsDeckrot()
    return Yellow_Original_Acts_Deck_rot
end

function getYellowOriginalActsDeckpos()
    return Yellow_Original_Acts_Deck_pos
end

-- Goat
function getGoatEncountersDeckPos()
    return Goat_Encounters_Deck_pos
end

function getGoatMembershipDeckPos()
    return Goat_Membership_Deck_pos
end

function getGoatRedCorruptionDeckPos()
    return Goat_Red_Corruption_Deck_pos
end

function getGoatGreenCorruptionDeckPos()
    return Goat_Green_Corruption_Deck_pos
end

function getGoatMonsterBagPos()
    return Goat_Monster_Bag_pos
end

function getGoatEncountersDeckRot()
    return Goat_Encounters_Deck_rot
end

function getGoatMembershipDeckRot()
    return Goat_Membership_Deck_rot
end

function getGoatRedCorruptionDeckRot()
    return Goat_Red_Corruption_Deck_rot
end

function getGoatGreenCorruptionDeckRot()
    return Goat_Green_Corruption_Deck_rot
end

function getGoatMonsterBagRot()
    return Goat_Monster_Bag_rot
end

function getPharaohBagId()
    return Pharaoh_Bag_id
end

function getPharaohExhibitEncounterDeckId()
    return Pharaoh_Exhibit_Encounter_Deck_Id
end

function getPharaohExhibitEncounterDeckpos()
    return Pharaoh_Exhibit_Encounter_Deck_pos
end

function getPharaohExhibitEncounterDeckrot()
    return Pharaoh_Exhibit_Encounter_Deck_rot
end

function getPharaohExhibitItemDeckid()
    return Pharaoh_Exhibit_Item_Deck_id
end

function getPharaohExhibitItemDeckid()
    return Pharaoh_Exhibit_Item_Deck_id
end

function getPharaohExhibitItemDeckpos()
    return Pharaoh_Exhibit_Item_Deck_pos
end

function getPharaohExhibitItemDeckrot()
    return Pharaoh_Exhibit_Item_Deck_rot
end

function getPharaohBenefitsDeckid()
    return Pharaoh_Benefits_Deck_id
end

function getPharaohBenefitsDeckpos()
    return Pharaoh_Benefits_Deck_pos
end

function getPharaohBenefitsDeckrot()
    return Pharaoh_Benefits_Deck_rot
end

function getPharaohDetrimentsDeckid()
    return Pharaoh_Detriments_Deck_id
end

function getPharaohDetrimentsDeckpos()
    return Pharaoh_Detriments_Deck_pos
end

function getPharaohDetrimentsDeckrot()
    return Pharaoh_Detriments_Deck_rot
end

function getPharaohAncientWhispersTokenId()
    return Pharaoh_Ancient_Whispers_Token_Id
end

function getPharaohAncientWhispersTokenpos()
    return Pharaoh_Ancient_Whispers_Token_pos
end

function getPharaohAncientWhispersTokenrot()
    return Pharaoh_Ancient_Whispers_Token_rot
end

function getPharaohPatrolMarkerId()
    return Pharaoh_Patrol_Marker_Id
end

function getPharaohPatrolMarkerpos()
    return Pharaoh_Patrol_Marker_pos
end

function getPharaohPatrolMarkerrot()
    return Pharaoh_Patrol_Marker_rot
end

-- Lurker

function getLurkerBagId()
    return Lurker_Bag_id
end

--returns the id to whoever calls it
function getLurkerGateMarkerBagId()
    return Lurker_Gate_Marker_Bag_id
end

--returns the id to whoever calls it
function getLurkerDunwGateMarkerBagId()
    return Lurker_Dunw_Gate_Marker_Bag_id
end

--returns the id to whoever calls it
function getLurkerKingGateMarkerBagId()
    return Lurker_King_Gate_Marker_Bag_id
end

--returns the id to whoever calls it
function getLurkerGateMarkerBagpos()
    return Lurker_Gate_Marker_Bag_pos
end

--returns the id to whoever calls it
function getLurkerDunwGateMarkerBagpos()
    return Lurker_Dunw_Gate_Marker_Bag_pos
end

--returns the id to whoever calls it
function getLurkerKingGateMarkerBagpos()
    return Lurker_King_Gate_Marker_Bag_pos
end

------------------------------ Setters ------------------------------------

function setInnsmouthLookDeckid(id)
    Innsmouth_Look_Deck_id = id
end

function setInnsmouthFactoryDeckid(id)
    Innsmouth_Factory_Deck_id = id
end

function setInnsmouthShoreDeckid(id)
    Innsmouth_Shore_Deck_id = id
end

function setInnsmouthChurchDeckid(id)
    Innsmouth_Church_Deck_id = id
end

function setInnsmouthMonsterbagid(id)
    Innsmouth_Monster_bag_id = id
end

function setDunwichMonsterbagid(id)
    Dunwich_Monster_bag_id = id
end

function setDunwichGateMarkerBagid(id)
    Dunwich_Gate_Marker_Bag_id = id
end

function setDunwichBlastedHeathDeckId(id)
    Dunwich_Blasted_Heath_Deck_id = id
end

function setDunwichVillageCommonsDeckId(id)
    Dunwich_Blasted_Heath_Deck_id = id
end

function setDunwichBackwoodsDeckId(id)
    Dunwich_Blasted_Heath_Deck_id = id
end

function setDunwichHorrorDeckId(id)
    Dunwich_Horror_Deck_id = id
end

function setDunwichConditionDeckId(id)
    Dunwich_Condition_Deck_id = id
end

function setDunwichRailPassDeckId(id)
    Dunwich_Rail_Pass_Deck_id = id
end

function setDunwichHorrorMonsterid(id)
    Dunwich_Horror_Monster_id = id
end

function setKingsportCaptainDeckId(id)
    Kingsport_Captain_Deck_id = id
end

function setKingsportChangedDeckId(id)
    Kingsport_Changed_Deck_id = id
end

function setKingsportHeadDeckId(id)
    Kingsport_Head_Deck_id = id
end

function setKingsportHarborsideDeckId(id)
    Kingsport_Harborside_Deck_id = id
end

function setKingsportCentralHillDeckId(id)
    Kingsport_Central_Hill_Deck_id = id
end

function setKingsportSouthShoreDeckId(id)
    Kingsport_South_Shore_Deck_id = id
end

function setKingsportRiftMarkerBagid(id)
    Kingsport_Rift_Marker_Bag_id = id
end

function setKingsportMonsterBagid(id)
    Kingsport_Monster_bag_id = id
end

function setKingsportRiftProgressMarkerBagid(id)
    Kingsport_Rift_Progress_Marker_Bag_id = id
end

-- Yellow

function setYellowActsDeckid(id)
    Yellow_Acts_Deck_id = id
end

function setYellowOriginalActsDeckid(id)
    Yellow_Original_Acts_Deck_id = id
end

function setYellowMagicalEffectDeckid(id)
    Yellow_Magical_Effect_Deck_id = id
end

-- Goat

function setGoatEncountersDeckid(id)
    Goat_Encounters_Deck_id = id
end

function setGoatMembershipDeckid(id)
    Goat_Membership_Deck_id = id
end

function setGoatRedCorruptionDeckid(id)
    Goat_Red_Corruption_Deck_id = id
end

function setGoatGreenCorruptionDeckId(id)
    Goat_Green_Corruption_Deck_Id = id
end

function setGoatMonsterBagId(id)
    Goat_Monster_Bag_Id = id
end

-- Pharaoh

function setPharaohExhibitEncounterDeckId(id)
    Pharaoh_Exhibit_Encounter_Deck_Id = id
end

function setPharaohExhibitItemDeckid(id)
    Pharaoh_Exhibit_Item_Deck_id = id
end

function setPharaohBenefitsDeckid(id)
    Pharaoh_Benefits_Deck_id = id
end

function setPharaohDetrimentsDeckid(id)
    Pharaoh_Detriments_Deck_id = id
end

function setPharaohAncientWhispersTokenId(id)
    Pharaoh_Ancient_Whispers_Token_Id = id
end

function setPharaohPatrolMarkerId(id)
    Pharaoh_Patrol_Marker_Id = id
end

--sets the id as given object
function setLurkerGateMarkerBagId(id)
    Lurker_Gate_Marker_Bag_id = id
end

--sets the id as given object
function setLurkerDunwGateMarkerBagId(id)
    Lurker_Dunw_Gate_Marker_Bag_id = id
end

--sets the id as given object
function setLurkerKingGateMarkerBagId(id)
    Lurker_King_Gate_Marker_Bag_id = id
end

------------------------------ Player Setup ------------------------------------

function getBankLoanId()
    return Board_Bank_Loan_deck_id
end

function getBoardRetainerDeckId()
    return Board_Retainer_Deck_Id
end

function getBoardBlessingCurseDeckId()
    return Board_Blessing_Curse_Deck_Id
end

function getSilverTwilightLodgeDeckId()
    return Silver_Twilight_Lodge_Deck_Id
end

function getPlayerStartingPosition(startLocation)
    return Player_Starting_Position[startLocation]
end

function getFirstPlayerMarker()
    return Board_First_Player_Marker
end

function getPhaseController()
    return Board_Phase_Controller
end
--------------------- Elements to put in discard pile -------------------------
function getBoardCommonItemDiscard()
    return Board_Common_Item_Discard
end

function getBoardUniqueItemDiscard()
    return Board_Unique_Item_Discard
end

function getBoardSpellDiscard()
    return Board_Spell_Discard
end

function getBoardSkillDiscard()
    return Board_Skill_Discard
end

function getBoardAllyDiscard()
    return Board_Ally_Discard
end

function getBoardInjuryDiscard()
    return Board_Injury_Discard
end

function getBoardMadnessDiscard()
    return Board_Madness_Discard
end

function getBoardBlessCurseDiscard()
    return Board_Bless_Curse_Discard
end

function getBoardDeputyDiscard()
    return Board_Deputy_Discard
end

function getBoardBankLoanDiscard()
    return Board_Bank_Loan_Discard
end

function getBoardChangedDiscard()
    return Board_Changed_Discard
end

function getBoardCaptainDiscard()
    return Board_Captain_Discard
end

function getBoardSheldonDiscard()
    return Board_Sheldon_Discard
end

function getBoardSheldonDiscard()
    return Board_Sheldon_Discard
end

function getBoardMagicalEffectDiscard()
    return Board_Magical_Effect_Discard
end

function getBoardRailPassDiscard()
    return Board_Rail_Pass_Discard
end

function getBoardSilverTwilightLodgeDiscard()
    return Board_Silver_Twilight_Lodge_Discard
end

function getBoardRetainerDiscard()
    return Board_Retainer_Discard
end

function getBoardRelationshipDiscard()
    return Board_Relationship_Discard
end

function getBoardDetrimentsDiscard()
    return Pharaoh_Detriments_Discard
end

function getBoardBenefitsDiscard()
    return Pharaoh_Benefits_Discard
end

function getBoardCorruptionDiscard()
    return Goat_Corruption_Discard
end

function getBoardExhibitItemsDiscard()
    return Pharaoh_Exhibit_Items_Discard
end


function getGoatMembershipDiscard()
    return Goat_Membership_Discard
end

function Switch_All_Locations(input)
    
    if switch_locations[input[1]] ~= nil then
        local deckId = switch_locations[input[1]]()
        return deckId
    else
        switch_locations.default()
    end
end
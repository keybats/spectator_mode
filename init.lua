dofile( "data/scripts/perks/perk.lua" )



function OnPlayerSpawned(player_entity) 
	--GamePrint( ModSettingGet( "spectator_mode.spawn_items_in_cave" ) )
	
	local init_check_flag = "qol_perks_init_done"
	if GameHasFlagRun( init_check_flag ) then
		return

end
GameAddFlagRun( init_check_flag )
	GamePrint ("spectator_mode.spawn_items_in_cave")
	if ( (ModSettingGet("spectator_mode.spawn_items_in_cave")) ) then
		GamePrint("yes")
		EntityLoad("mods/spectator_mode/files/entities/items/pickup/not_evil_eye.xml", 700, -96)
		perk_spawn( 751, -96, "GENOME_MORE_HATRED", true )
		perk_spawn( 751, -96, "GENOME_MORE_HATRED", true )
		perk_spawn( 751, -96, "GENOME_MORE_HATRED", true )
		perk_spawn( 740, -96, "REMOVE_FOG_OF_WAR", true )
	end
end
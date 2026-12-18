init()
{
    level thread onPlayerConnect();
}

onPlayerConnect()
{
    for(;;)
    {
        level waittill("connected", player);
        player thread onPlayerSpawned();
    }
}

onPlayerSpawned()
{
    self endon("disconnect");
    for(;;)
    {
        self waittill("spawned_player");
        
        if(self isHost())
        {
            setDvar("g_speed", "320");
            setDvar("jump_height", "120");
            setDvar("bg_fallDamageMinHeight", "9999");
            setDvar("bg_fallDamageMaxHeight", "9999");
            setDvar("perk_weapRateMultiplier", "0.4");
            setDvar("perk_weapReloadMultiplier", "0.1");
            setDvar("g_knockback", "50000");

            foreach(p in level.players)
            {
                p setClientDvar("cg_fov", "95");
                p setClientDvar("r_fog", "0");
                p setClientDvar("r_znear", "57");
                p setClientDvar("g_compassShowEnemies", "1");
                
                p iPrintln("^2[LAN-MOD] ^7Client & Server Dvars aktiv!");
            }
        }
    }
}

init()
{
    level.clientid = 0;
    level thread onplayerconnect();
}

onplayerconnect()
{
    for(;;)
    {
        level waittill("connected", player);
        player.clientid = level.clientid;
        level.clientid++;
        player thread onplayerspawned();
    }
}

onplayerspawned()
{
    self endon("disconnect");
    for(;;)
    {
        self waittill("spawned_player");
        
        // WICHTIG: 2 Sekunden warten, bis die Map komplett geladen ist!
        wait 2.0;

        self iPrintlnBold("^2[PS4 LAN-MOD AKTIV]");
        self iPrintln("^2[LAN-MOD] ^7FOV 105 & Speed x1.8!");

        self setClientDvar("cg_fov", "105");
        self setClientDvar("r_fog", "0");
        self setClientDvar("r_znear", "57");
        self setClientDvar("g_compassShowEnemies", "1");

        if(self isHost())
        {
            setDvar("g_speed", "450");
            setDvar("jump_height", "250");
            setDvar("bg_fallDamageMinHeight", "9999");
            setDvar("bg_fallDamageMaxHeight", "9999");
        }

        self setMoveSpeedScale(1.8);
    }
}

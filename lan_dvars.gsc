init()
{
    level.clientid = 0;
    level thread onplayerconnect();
}

onplayerconnect()
{
    for(;;)
    {
        level waittill("connecting", player);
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
        wait 0.25;

        // Text-Feedback auf beiden Konsolen
        self iPrintlnBold("^2[PS4 LAN-MOD AKTIV]");
        self iPrintln("^2[LAN-MOD] ^7Dvars geladen!");

        // Client-Dvars (Host & 2. Konsole)
        self setClientDvar("cg_fov", "105");
        self setClientDvar("cg_gun_x", "4");
        self setClientDvar("r_fog", "0");
        self setClientDvar("r_znear", "57");
        self setClientDvar("g_compassShowEnemies", "1");
        self setClientDvar("cg_laserForceOn", "1");

        // Server-Dvars (Host)
        if(self isHost())
        {
            setDvar("g_speed", "450");
            setDvar("jump_height", "250");
            setDvar("bg_fallDamageMinHeight", "9999");
            setDvar("bg_fallDamageMaxHeight", "9999");
            setDvar("perk_weapRateMultiplier", "0.35");
            setDvar("perk_weapReloadMultiplier", "0.05");
            setDvar("g_knockback", "80000");
        }

        self setMoveSpeedScale(1.8);
    }
}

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
        wait 0.2;

        // 1. Großer Text mittig & unten links auf BEIDEN Konsolen
        self iPrintlnBold("^2[PS4 LAN-MOD AKTIV] ^7FOV 105 & Speed x1.8!");
        self iPrintln("^2[LAN-MOD] ^7Client-Dvars aktiv!");

        // 2. Client-Dvars direkt auf jedem Spieler (Host & 2. Konsole)
        self setClientDvar("cg_fov", "105");
        self setClientDvar("cg_gun_x", "4");
        self setClientDvar("r_fog", "0");
        self setClientDvar("r_znear", "57");
        self setClientDvar("g_compassShowEnemies", "1");
        self setClientDvar("cg_laserForceOn", "1");

        // 3. Server-Dvars (Host)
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

        // 4. Spieler-Geschwindigkeit direkt hochsetzen (sofort spürbar!)
        self setMoveSpeedScale(1.8);
    }
}

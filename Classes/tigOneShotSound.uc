//=============================================================================
// tigOneShotSound.uc
// Invisible one-shot sound emitter (temporarily visible as a sprite for debugging).
//=============================================================================
class tigOneShotSound extends tigEffect;

var float InitialLife;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    InitialLife = LifeSpan;
    PlaySound(Sound'TeamInsta.Arghg.tigRailgunFire', SLOT_None, 4.0, True, 3000.0, 1.0);

    SetTimer(0.08, True); // Spawns ~12 sparks/sec while active
}

function Timer()
{
    local tigSparkSmall Spark;
    local vector SpawnLoc;
    local float LifeFrac;

    // Don't spawn new sparks if we're basically done
    if (LifeSpan <= 0.05 || InitialLife <= 0.0)
        return;

    LifeFrac = FClamp(LifeSpan / InitialLife, 0.0, 1.0);

    // Random point in/on a 48uu sphere around this actor
    SpawnLoc = Location + (VRand() * 48.0);

    Spark = Spawn(class'tigSparkSmall',,, SpawnLoc, rotator(Location - SpawnLoc));
    if (Spark != None)
    {
        Spark.SetTeam(MyTeam);
        Spark.InitPull(Location);

        // Sync spark lifespan and starting glow to tigOneShotSound's remaining life
        Spark.InitialLife = FMin(Spark.InitialLife, LifeSpan);
        Spark.LifeSpan    = Spark.InitialLife;
        Spark.StartGlow  *= LifeFrac;
        Spark.ScaleGlow   = Spark.StartGlow;
    }
}

defaultproperties
{
    bHidden=True
    DrawType=DT_Sprite
    //Texture=Texture'TeamInsta.XmasEgg.cat_potential_fail'
    Physics=PHYS_None
    bCollideActors=False
    bCollideWorld=False
    bBlockActors=False
    bBlockPlayers=False
    RemoteRole=ROLE_SimulatedProxy
    LifeSpan=4.200000
    SoundVolume=255
}
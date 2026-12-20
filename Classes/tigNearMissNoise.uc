//=============================================================================
// tigNearMissNoise.uc
// Spawned at the closest point along a hitscan beam to a nearby player.
//=============================================================================
class tigNearMissNoise extends Actor;

var Sound NearMissSound;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();

    if (Level.NetMode != NM_DedicatedServer && NearMissSound != None)
    {
        PlaySound(NearMissSound, SLOT_None, 1.0, False, 512.0, 0.95 + FRand() * 0.10);
    }
}

defaultproperties
{
    RemoteRole=ROLE_SimulatedProxy
    bHidden=True
    DrawType=DT_None
    LifeSpan=1.000000
    NearMissSound=Sound'TeamInsta.Arghg.tigVerySmallHiTinyLazer'
}
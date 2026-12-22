//=============================================================================
// tigOneShotSound.uc
// Invisible one-shot sound emitter that self-destructs after playing.
//=============================================================================
class tigOneShotSound extends Actor;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();

    if (Level.NetMode != NM_DedicatedServer)
        PlaySound(Sound'TeamInsta.Arghg.tigRailgunFire', SLOT_None, 2.0, False, 1600.0, 1.0);
}

defaultproperties
{
    bHidden=True
    DrawType=DT_None
    Physics=PHYS_None
    RemoteRole=ROLE_SimulatedProxy
    LifeSpan=2.000000   // Set slightly longer than tigRailgunFire's .wav length
    SoundVolume=128
}
//=============================================================================
// BeamNoiseFXSmall.
//=============================================================================
class tigAmbientBeam expands tigEffect;

var() float VisualFadeTime;
var() byte initialSoundPitch;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();

    Velocity = Vector(Rotation) * 5000.0;
    LoopAnim('SpinMEee', 1.0); // adjust rate (e.g., 2.0 for faster spin)
}

simulated event Tick(float DeltaTime)
{
    local float Elapsed;
    local float VisAlpha;
    local float AudAlpha;

    if ( Level.NetMode == NM_DedicatedServer || default.LifeSpan <= 0.0 )
        return;

    Elapsed = default.LifeSpan - LifeSpan;

    // Visual fade: 100% -> 0% over 1.5 seconds, then hidden
    if ( Elapsed < VisualFadeTime )
    {
        VisAlpha = FClamp(1.0 - (Elapsed / VisualFadeTime), 0.0, 1.0);
        ScaleGlow = default.ScaleGlow * VisAlpha;
        AmbientGlow = ScaleGlow * 210;
    }
    else
    {
        ScaleGlow = 0.0;
        AmbientGlow = 0;
        bHidden = True;
    }

    // Audio fade: 100% -> 0% over full 2.0 second lifespan
    AudAlpha = FClamp(LifeSpan / default.LifeSpan, 0.0, 1.0);
    SoundVolume = byte(float(default.SoundVolume) * AudAlpha);
    SoundPitch= byte(float(default.initialSoundPitch) - ( default.initialSoundPitch * AudAlpha *0.25));
    
}

defaultproperties
{
    DrawScale=4;
    VisualFadeTime=2.500000
    bFadeScaleGlow=False
    bFadeDrawScale=False
    bFadeLight=False
    tigEffectSound=None
    Physics=PHYS_Projectile
    bCollideWorld=False
    bCollideActors=False
    DrawType=DT_Mesh
    Mesh=BeamFxSmall
    Style=STY_Translucent
    bUnlit=True
    ScaleGlow=1.000000
    LifeSpan=2.000000
    AmbientSound=Sound'TeamInsta.Arghg.tigblipsloop_beefy'


    SoundRadius=90
    SoundVolume=120
    SoundPitch=64
    RemoteRole=ROLE_None
    AnimSequence=SpinMEee
    bClientAnim=True
    initialSoundPitch=64
}
//=============================================================================
// TigSpiralVictimHit.uc
// Spawned at victim location on hit, facing opposite to HitNormal.
// Expands Fatness from 64 -> 192 over its LifeSpan with steady dynamic light.
//=============================================================================
class TigSpiralVictimHit extends TigSpiralLarge;

var float StartFatness;
var float EndFatness;
var float TotalLife;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    PlayAnim('SpinOut', StartAnimRate);
    TotalLife = FMax(LifeSpan, 0.01);
    Fatness   = byte(StartFatness);
}

simulated function Tick(float DeltaTime)
{
    local float Frac;

    Super.Tick(DeltaTime);

    if (TotalLife <= 0.0)
        return;

    // 0.0 at spawn -> 1.0 when LifeSpan expires
    Frac = 1.0 - FClamp(LifeSpan / TotalLife, 0.0, 1.0);
    Fatness = byte(Lerp(Frac, StartFatness, EndFatness));
}

simulated function float Lerp(float Alpha, float A, float B)
{
    return A + (B - A) * Alpha;
}

defaultproperties
{
    StartFatness=64.000000
    EndFatness=192.000000
    Fatness=64
    DrawScale=2.000000
    bFadeDrawScale=False
    ScaleGlow=1.000000
    LifeSpan=1.000000
    bDestroyOnAnimEnd=True
    LightType=LT_Steady
    LightEffect=LE_None
    LightBrightness=64
    LightHue=0
    LightSaturation=10
    LightRadius=32
    LightCone=0
    LightPeriod=0
    LightPhase=0
}
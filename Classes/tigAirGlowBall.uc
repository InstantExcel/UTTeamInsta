//=============================================================================
// tigAirGlowBall.
// Extends tigRicoTrail; overrides lifespan, scale, and glow-only fade.
//=============================================================================
class tigAirGlowBall extends tigRicoTrail;

var float InitialLife;
var float StartGlow;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();

    // Random constant scale between 0.5 and 1.0
    DrawScale = 0.5 + FRand() * 0.5;

    // Random fade-out time between 2.0 and 3.0 seconds
    InitialLife = 2.0 + FRand() * 1.0;
    LifeSpan = InitialLife;
    StartGlow = ScaleGlow;
}

simulated function Tick(float DeltaTime)
{
    // Transparency fade only; do not shrink DrawScale
    if (Level.NetMode != NM_DedicatedServer && InitialLife > 0.0)
    {
        ScaleGlow = FClamp((LifeSpan / InitialLife) * StartGlow, 0.0, StartGlow);
    }
}

simulated function HitWall(vector HitNormal, actor HitWall)
{
    local tigSplatSmall Splat;

    Splat = Spawn(class'tigSplatSmall',,, Location + HitNormal * 2.0, rotator(HitNormal));
    if ( Splat != None )
    {
        Splat.SetTeam(MyTeam);
        Splat.PlayAnim('Splosm', 0.25, 0.0); // slower than weapon wall hit
        Splat.DrawScale = Splat.DrawScale *0.5; 
    }

    Destroy();
}

defaultproperties
{
    bFadeDrawScale=False
    bFadeScaleGlow=False
    Physics=PHYS_Projectile
    LifeSpan=3.000000
}
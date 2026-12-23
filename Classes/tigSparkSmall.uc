//=============================================================================
// tigSparkSmall.uc.
// Extends tigRicoTrail; fades glow and accelerates inward toward a target.
//=============================================================================
class tigSparkSmall extends tigRicoTrail;

var float InitialLife;
var float StartGlow;

var vector TargetLoc;
var bool bPullToTarget;
var float PullSpeed;       // Current inward speed
var float PullAccel;       // Acceleration per second (starts slow, speeds up)
var float KillRadius;      // Destroy when this close to center

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();

    // Random constant scale between 0.5 and 1.0
    DrawScale = 0.4 * ( 0.5 + FRand() * 0.5) ;

    // Random fade-out time between 2.0 and 3.0 seconds
    InitialLife = 2.0 + FRand() * 1.0;
    LifeSpan = InitialLife;
    StartGlow = ScaleGlow;
}

// Call this right after spawning from tigOneShotSound
function InitPull(vector Center)
{
    TargetLoc = Center;
    bPullToTarget = True;
    PullSpeed = 5.0; // Starts very slow
    Velocity = Normal(TargetLoc - Location) * PullSpeed;
}

simulated function Tick(float DeltaTime)
{
    local vector ToTarget;
    local float Dist;

    // Transparency fade only; do not shrink DrawScale
    if (Level.NetMode != NM_DedicatedServer && InitialLife > 0.0)
    {
        ScaleGlow = FClamp((LifeSpan / InitialLife) * StartGlow, 0.0, StartGlow);
    }

    // Drift inward: start slow, accelerate fast as it nears TargetLoc
    if (bPullToTarget)
    {
        ToTarget = TargetLoc - Location;
        Dist = VSize(ToTarget);

        if (Dist <= KillRadius)
        {
            Destroy();
            return;
        }

        // Increase speed over time (tweak PullAccel for faster/slower snap-in)
        PullSpeed += PullAccel * DeltaTime;

        // Extra ramp-up when close to the center for a strong "suction" feel
        if (Dist < 24.0)
            PullSpeed += (24.0 - Dist) * 10.0 * DeltaTime;

        Velocity = Normal(ToTarget) * PullSpeed;
    }
}

simulated function HitWall(vector HitNormal, actor HitWall)
{
    Destroy();
}

defaultproperties
{
    ScaleGlow=4
    bFadeDrawScale=False
    bFadeScaleGlow=False
    Physics=PHYS_Projectile
    LifeSpan=3.000000
    PullAccel=140.000000
    KillRadius=4.000000
    TeamSkins(0)=Texture'TeamInsta.Skins.smTigSpark00'
    TeamSkins(1)=Texture'TeamInsta.Skins.smTigSpark01'
    TeamSkins(2)=Texture'TeamInsta.Skins.smTigSpark02'
    TeamSkins(3)=Texture'TeamInsta.Skins.smTigSpark03'
    TeamSkins(4)=Texture'TeamInsta.Skins.smTigSpark04'


}
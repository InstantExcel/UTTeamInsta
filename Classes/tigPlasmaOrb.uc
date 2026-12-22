//=============================================================================
// tigPlasmaOrb.uc
// Spawns when a player is shot; matches victim velocity and arcs lightning
// to nearby carcasses and BSP walls within 333 uu for 2 seconds.
//=============================================================================
class tigPlasmaOrb extends tigEffect;

var float ArcRadius;
var float PulseInterval;
var int MaxCarcassArcsPerPulse;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();

    // :: Spin me round!  :: 
    if (Level.NetMode != NM_DedicatedServer)
        LoopAnim('SpinMee', 1.0, 0.0);

    // Start firing lightning pulses on a timer
    SetTimer(PulseInterval, True);

    
}

function InitOrb(vector VictimVelocity, vector BeamDir, byte KillerTeam)
{
    SetTeam(KillerTeam);

    // :: Mix velicty from weapon beam and victim direction / speed .. 
    Velocity = (VictimVelocity * 0.80) + (Normal(BeamDir) * 2000.0 * 0.20);
    SetPhysics(PHYS_Projectile);
}

function Timer()
{
    local tigPlasmaLightFX FX;
    local Carcass C;
    local vector RayDir, EndLoc, HitLoc, HitNorm;
    local Actor HitActor;
    local int CarcassCount;

    // 1. Arc lightning to nearby Carcass / gib objects within 333 units
    CarcassCount = 0;
    foreach RadiusActors(class'Carcass', C, ArcRadius, Location)
    {
        if (C == None || C.bDeleteMe)
            continue;

        FX = Spawn(class'tigPlasmaLightFX',,, Location, rotator(C.Location - Location));
        if (FX != None)
        {
            FX.MaxTreeRadius = ArcRadius;
            FX.InitLightningToTarget(MyTeam, C.Location);
        }

        CarcassCount++;
        if (CarcassCount >= MaxCarcassArcsPerPulse)
            break;
    }

    // 2. Random trace up to 333 units; if it hits BSP, arc lightning to that point
    RayDir = VRand();
    EndLoc = Location + RayDir * ArcRadius;
    HitActor = Trace(HitLoc, HitNorm, EndLoc, Location, False);

    if (HitActor == Level && VSize(HitLoc - Location) >= 24.0)
    {
        FX = Spawn(class'tigPlasmaLightFX',,, Location, rotator(RayDir));
        if (FX != None)
        {
            FX.MaxTreeRadius = ArcRadius;
            FX.InitLightningToTarget(MyTeam, HitLoc);
        }
    }
}

defaultproperties
{
    bFadeScaleGlow=True
    bFadeDrawScale=False
    ArcRadius=600.000000
    PulseInterval=0.250000
    MaxCarcassArcsPerPulse=2
    Physics=PHYS_Projectile
    RemoteRole=ROLE_SimulatedProxy
    LifeSpan=0.2500000
    DrawType=DT_Mesh
    Style=STY_Translucent
    bUnlit=True
    bCollideWorld=True
    bBounce=True
    Mesh=LodMesh'TeamInsta.PlasmaBall'
    TeamSkins(0)=Texture'TeamInsta.Skins.beambolt_00'
    TeamSkins(1)=Texture'TeamInsta.Skins.beambolt_01'
    TeamSkins(2)=Texture'TeamInsta.Skins.beambolt_02'
    TeamSkins(3)=Texture'TeamInsta.Skins.beambolt_03'
    TeamSkins(4)=Texture'TeamInsta.Skins.beambolt_04'
    DrawScale=0.25
    ScaleGlow=1.500000
    tigEffectSound=None
    AmbientSound=None
    SoundVolume=0
    
}
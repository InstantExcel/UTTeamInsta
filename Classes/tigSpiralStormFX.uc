//=============================================================================
// tigSpiralStormFX.uc
// Rising spiral lightning column with reaching arcs and floating plasma orbs.
//=============================================================================
class tigSpiralStormFX extends tigEffect;

var float MeshUnitLength;    // Exact length of tigPlasmaLine at DrawScale=1.0
var float SpiralRadius;      // Radius of the upward helix (uu)
var float HeightStep;        // Vertical climb per tick (uu)
var float AngleStep;         // Radians rotated per tick
var float PulseInterval;     // Time between spiral steps (seconds)
var float ArcRadius;         // Max distance for tip branches to reach players/walls
var int MaxSteps;            // Total segments in the spiral column

var int CurrentStep;
var float CurrentAngle;
var vector OriginLoc;
var tigWallBlob blob ;
var vector LastTipLoc;

simulated function PostBeginPlay()
{
    // Empty so tigEffect doesn't auto-play tigEffectSound on spawn
}

function InitSpiral(byte KillerTeam)
{
    SetTeam(KillerTeam);

    OriginLoc    = Location;
    CurrentStep  = 0;
    CurrentAngle = FRand() * 6.283185; // Random start angle (0..2*pi)
    LastTipLoc   = OriginLoc;

    SpawnRisingOrbs();
    SetTimer(PulseInterval, True);
}

function SpawnRisingOrbs()
{
    local int i, OrbCount;
    local tigPlasmaOrb Orb;
    local vector SpawnLoc, Vel;

    OrbCount = 20 + Rand(11); // 20 to 30 orbs
    for (i = 0; i < OrbCount; i++)
    {
        SpawnLoc = OriginLoc + (VRand() * 48.0);
        SpawnLoc.Z = OriginLoc.Z + (FRand() * 32.0);

        Orb = Spawn(class'tigPlasmaOrb',,, SpawnLoc, RotRand());
        if (Orb != None)
        {
            Orb.SetTeam(MyTeam);
            Orb.SetPhysics(PHYS_Projectile);

            // Drift gently outward and float upward into the sky
            Vel.X = (FRand() * 2.0 - 1.0) * 140.0;
            Vel.Y = (FRand() * 2.0 - 1.0) * 140.0;
            Vel.Z = 220.0 + FRand() * 260.0;
            Orb.Velocity = Vel;

            // Let them float for longer than the default 0.25s hit orb
            Orb.LifeSpan = 2.0 + FRand() * 1.5;
            Orb.DrawScale = 0.25 + FRand() * 0.25;
        }
    }
}

function Timer()
{
    local vector NextTip, Delta, HitLoc, HitNorm, EndLoc, RayDir;
    local float SegLen;
    local tigPlasmaSegment Seg;
    local tigPlasmaLightFX ArcFX;
    local Pawn P, ClosestPawn;
    local Actor HitActor;
    local float BestDist, Dist;

    CurrentStep++;
    if (CurrentStep > MaxSteps)
    {
        SetTimer(0.0, False);
        Destroy();
        return;
    }

    // Add slight random wobble to radius and height for an organic feel
    CurrentAngle += AngleStep + (FRand() * 0.25 - 0.125);
    NextTip.X = OriginLoc.X + Cos(CurrentAngle) * (SpiralRadius + (FRand() * 32.0 - 16.0));
    NextTip.Y = OriginLoc.Y + Sin(CurrentAngle) * (SpiralRadius + (FRand() * 32.0 - 16.0));
    NextTip.Z = OriginLoc.Z + (CurrentStep * HeightStep);

    // Connect LastTipLoc -> NextTip with a plasma segment
    Delta = NextTip - LastTipLoc;
    SegLen = VSize(Delta);
    if (SegLen >= 1.0)
    {
        Seg = Spawn(class'tigPlasmaSegment',,, LastTipLoc, rotator(Delta));
        if (Seg != None)
        {
            Seg.DrawScale = SegLen / MeshUnitLength;
            Seg.SetTeam(MyTeam);
        }
    }



    // 1. Reach out from the tip to the nearest living Pawn within ArcRadius
    BestDist = ArcRadius;
    ClosestPawn = None;
    foreach RadiusActors(class'Pawn', P, ArcRadius, NextTip)
    {
        if (P == None || P.Health <= 0 || P.bDeleteMe)
            continue;

        Dist = VSize(P.Location - NextTip);
        if (Dist < BestDist)
        {
            BestDist = Dist;
            ClosestPawn = P;
        }
    }

    if (ClosestPawn != None)
    {
        ArcFX = Spawn(class'tigPlasmaLightFX',,, NextTip, rotator(ClosestPawn.Location - NextTip));
        if (ArcFX != None)
        {
            ArcFX.MaxTreeRadius = ArcRadius;
            ArcFX.InitLightningToTarget(MyTeam, ClosestPawn.Location);
        }
    }
    else
    {
        // 2. Otherwise trace randomly and arc to a nearby surface if hit
        RayDir = VRand();
        EndLoc = NextTip + RayDir * ArcRadius;
        HitActor = Trace(HitLoc, HitNorm, EndLoc, NextTip, False);
        if (HitActor != None && VSize(HitLoc - NextTip) >= 24.0)
        {
            ArcFX = Spawn(class'tigPlasmaLightFX',,, NextTip, rotator(RayDir));
            if (ArcFX != None)
            {
                ArcFX.MaxTreeRadius = ArcRadius;
                ArcFX.InitLightningToTarget(MyTeam, HitLoc);
            }
        }
    }

    LastTipLoc = NextTip;

        // Occasional little wall blobs along the spiral
    if (FRand() < 0.35)
    {
        Blob = Spawn(class'tigWallBlob',,, NextTip + (VRand() * 12.0), RotRand());
        if (Blob != None)
            Blob.SetTeam(MyTeam);
    }
}

defaultproperties
{
    bHidden=True
    DrawType=DT_None
    Physics=PHYS_None
    RemoteRole=ROLE_SimulatedProxy
    MeshUnitLength=52.000000
    SpiralRadius=72.000000
    HeightStep=48.000000
    AngleStep=0.650000
    PulseInterval=0.040000
    ArcRadius=512.000000
    MaxSteps=28
    LifeSpan=3.000000
}
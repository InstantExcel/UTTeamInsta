//=============================================================================
// tigPlasmaLightFX.uc
// Generates a 3D dendritic lightning structure (random walk OR targeted arc).
//=============================================================================
class tigPlasmaLightFX extends tigEffect;

var float MeshUnitLength;    // Exact length of tigPlasmaLine at DrawScale=1.0 in UnrealEd
var float InitialLength;     // Length of the first branch segment (uu)
var float LengthDecay;       // Multiplier per step (for random walk mode)
var float MinLength;         // Stop recursing when segment length drops below this
var float MaxTreeRadius;     // Hard cap on how far any branch can grow from origin (uu)
var float MaxConeDeg;        // Max angle deviation from previous direction (degrees)
var float TargetJitterDeg;   // Randomness cone around the target vector (Mode B)
var float SplitChance;       // Probability a segment bifurcates (0.0 - 1.0)
var int MaxSplits;           // Max number of bifurcations allowed per tree
var int MaxDepth;            // Safety cap on recursion depth
var int SplitsUsed;

simulated function PostBeginPlay()
{
    // Intentionally empty so tigEffect doesn't auto-play tigEffectSound on spawn
}

// Mode A: Random walk in 3D space (if InitialDir is provided, deflects >= 5 deg off its plane)
function InitLightning(byte KillerTeam, optional vector InitialDir)
{
    local vector StartDir, PlaneNorm;

    SetTeam(KillerTeam);
    SplitsUsed = 0;
    SpawnInwardSparks();

    if (VSize(InitialDir) < 0.01)
    {
        StartDir = VRand();
    }
    else
    {
        PlaneNorm = Normal(InitialDir);
        StartDir = RandomDirAbovePlane(PlaneNorm, 5.0);
    }

    BuildRandomBranch(Location, StartDir, InitialLength, 0);
    LifeSpan = 0.05;
}

// Mode B: Walk with randomness toward a specific X/Y/Z TargetLocation
function InitLightningToTarget(byte KillerTeam, vector TargetLocation)
{
    local vector ToTarget;
    local float Dist;

    SetTeam(KillerTeam);
    SplitsUsed = 0;
    SpawnInwardSparks();

    ToTarget = TargetLocation - Location;
    Dist = VSize(ToTarget);

    if (Dist < 1.0)
    {
        LifeSpan = 0.05;
        return;
    }

    if (Dist > MaxTreeRadius)
        TargetLocation = Location + Normal(ToTarget) * MaxTreeRadius;

    BuildTargetedBranch(Location, TargetLocation, InitialLength, 0);
    LifeSpan = 0.05;
}

function vector RandomDirAbovePlane(vector PlaneNormal, float MinDeg)
{
    local vector Candidate;
    local float MinDot, DotVal;
    local int Attempts;

    MinDot = Sin(MinDeg * 0.01745329); // sin(5 deg)

    for (Attempts = 0; Attempts < 12; Attempts++)
    {
        Candidate = VRand();
        DotVal = Candidate dot PlaneNormal;

        if (DotVal < 0.0)
        {
            Candidate = -Candidate;
            DotVal = -DotVal;
        }

        if (DotVal >= MinDot)
            return Normal(Candidate);
    }

    return Normal(PlaneNormal + VRand() * 0.5);
}

function vector RandomDirInCone(vector BaseDir, float MaxDeg)
{
    local rotator BaseRot;
    local float MaxRotUnits;

    BaseRot = rotator(Normal(BaseDir));
    MaxRotUnits = MaxDeg * 182.044;

    BaseRot.Pitch += (FRand() * 2.0 - 1.0) * MaxRotUnits;
    BaseRot.Yaw   += (FRand() * 2.0 - 1.0) * MaxRotUnits;
    BaseRot.Roll   = Rand(65536);

    return Normal(vector(BaseRot));
}

function SpawnSegment(vector StartPt, vector Dir, float SegLen)
{
    local tigPlasmaSegment Seg;
    local tigWallBlob Blob;
    local float RawPitch;

    if (SegLen < 1.0)
        return;

    Seg = Spawn(class'tigPlasmaSegment',,, StartPt, rotator(Dir));
    if (Seg != None)
    {
        Seg.DrawScale = SegLen / MeshUnitLength;
        Seg.SetTeam(MyTeam);
    }

    // 5% chance to spawn a tigWallBlob at this branch
    if (FRand() < 0.05)
    {
        Blob = Spawn(class'tigWallBlob',,, StartPt, rotator(Dir));
        if (Blob != None)
            Blob.SetTeam(MyTeam);
    }
    /*
    // 10% chance to play tigEffectSound on the segment so it isn't cut off when this actor dies
    if (FRand() < 0.10 && tigEffectSound != None)
    {
        RawPitch = 48.0 + (1.0 - FClamp(SegLen / InitialLength, 0.0, 1.0)) * 32.0;
        if (Seg != None)
            Seg.PlaySound(tigEffectSound, SLOT_None, 2.0, False, 1600.0, RawPitch / 64.0);
        //Log("FX=" @ self @ "Sound Pitch: [" @ RawPitch @ "]");
    }
    */
}

// Mode A recursive builder
function BuildRandomBranch(vector StartPt, vector Dir, float SegLen, int Depth)
{
    local vector EndPt, NextDir, SplitDir, HitLoc, HitNorm;
    local float NextLen;
    local Actor HitActor;
    local tigEffect Corona;

    if (Depth >= MaxDepth || SegLen < MinLength)
        return;

    if (VSize(StartPt - Location) >= MaxTreeRadius)
        return;

    EndPt = StartPt + (Dir * SegLen);

    // Hit-trace segments that are more than 4 steps along
    if (Depth >= 4)
    {
        HitActor = Trace(HitLoc, HitNorm, EndPt, StartPt, False);
        if (HitActor != None)
        {
            SpawnSegment(StartPt, Dir, VSize(HitLoc - StartPt));

            Corona = Spawn(class'TeamInsta.tigHitWall',,, HitLoc + HitNorm * 2.0, rotator(HitNorm));
            if (Corona != None)
            {
                Corona.DrawScale *= 0.4;
                Corona.SetTeam(MyTeam);
                //Corona.PlaySound(Sound'TeamInsta.Arghg.tigMinHit', SLOT_None, 1.5, False, 1024.0, 1.0);
            }

            return;
        }
    }

    SpawnSegment(StartPt, Dir, SegLen);

    NextLen = SegLen * LengthDecay;
    NextDir = RandomDirInCone(Dir, MaxConeDeg);
    BuildRandomBranch(EndPt, NextDir, NextLen, Depth + 1);

    if (SplitsUsed < MaxSplits && FRand() < SplitChance)
    {
        SplitsUsed++;
        SplitDir = RandomDirInCone(Dir, MaxConeDeg * 1.4);
        BuildRandomBranch(EndPt, SplitDir, NextLen * 0.85, Depth + 1);
    }
}

// Mode B recursive builder (biased toward TargetLocation)
function BuildTargetedBranch(vector StartPt, vector TargetPt, float StepLen, int Depth)
{
    local vector ToTarget, Dir, EndPt, SplitDir, HitLoc, HitNorm;
    local float DistRemaining, ActualLen;
    local Actor HitActor;
    local tigEffect Corona;

    if (Depth >= MaxDepth)
        return;

    ToTarget = TargetPt - StartPt;
    DistRemaining = VSize(ToTarget);

    if (DistRemaining < 1.0)
        return;

    if (DistRemaining <= StepLen * 1.25 || Depth == MaxDepth - 1)
    {
        SpawnSegment(StartPt, Normal(ToTarget), DistRemaining);
        return;
    }

    Dir = RandomDirInCone(Normal(ToTarget), TargetJitterDeg);
    ActualLen = StepLen * (0.85 + FRand() * 0.30);
    if (ActualLen > DistRemaining)
        ActualLen = DistRemaining;

    EndPt = StartPt + (Dir * ActualLen);

    // Hit-trace segments that are more than 4 steps along
    if (Depth >= 4)
    {
        HitActor = Trace(HitLoc, HitNorm, EndPt, StartPt, False);
        if (HitActor != None)
        {
            SpawnSegment(StartPt, Dir, VSize(HitLoc - StartPt));

            Corona = Spawn(class'TeamInsta.tigHitWall',,, HitLoc + HitNorm * 2.0, rotator(HitNorm));
            if (Corona != None)
            {
                Corona.DrawScale *= 0.4;
                Corona.SetTeam(MyTeam);
                Corona.PlaySound(Sound'TeamInsta.Arghg.tigMinHit', SLOT_None, 1.5, False, 1024.0, 1.0);
            }

            return;
        }
    }

    SpawnSegment(StartPt, Dir, ActualLen);

    if (SplitsUsed < MaxSplits && FRand() < SplitChance)
    {
        SplitsUsed++;
        SplitDir = RandomDirInCone(Dir, MaxConeDeg * 1.5);
        BuildRandomBranch(EndPt, SplitDir, ActualLen * 0.65, Depth + 2);
    }

    BuildTargetedBranch(EndPt, TargetPt, StepLen, Depth + 1);
}


function SpawnInwardSparks()
{
    local int i, SparkCount;
    local tigSparkSmall Spark;
    local vector SpawnLoc;

    SparkCount = 20 + Rand(11); // 20 to 30 inclusive
    for (i = 0; i < SparkCount; i++)
    {
        SpawnLoc = Location + (VRand() * (16.0 + FRand() * 32.0));
        Spark = Spawn(class'tigSparkSmall',,, SpawnLoc, rotator(Location - SpawnLoc));
        if (Spark != None)
        {
            Spark.SetTeam(MyTeam);
            Spark.InitPull(Location);
        }
    }
}

defaultproperties
{
    RemoteRole=ROLE_SimulatedProxy
    bHidden=True
    DrawType=DT_None
    MeshUnitLength=52.000000
    InitialLength=64.000000
    LengthDecay=0.780000
    MinLength=12.000000
    MaxTreeRadius=800.000000
    MaxConeDeg=30.000000
    TargetJitterDeg=22.000000
    SplitChance=0.350000
    MaxSplits=3
    MaxDepth=8
    LifeSpan=0.800000
    
    AmbientSound=None
    SoundVolume=90
}
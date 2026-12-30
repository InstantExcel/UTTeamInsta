//=============================================================================
// tigAirKillFX.
// Spawned from tigMutTeamInstaGib.ScoreKill when a victim is killed mid-air.
//=============================================================================
class tigAirKillFX extends Actor;

var byte MyTeam;
var Sound tigMedHit;
var int MinGlowBalls;
var int ExtraGlowBalls;
var int MinWallBlobs;
var int ExtraWallBlobs;
var float MaxSpreadDeg;
var float SpawnRadius;

function InitAirKill(Pawn Victim, Pawn Killer , byte KillerTeam)
{
    local tigEffect AirHitFX;
    local tigAirGlowBall Ball;
    local tigWallBlob Blob;
    local vector BaseVel, Dir, SpawnPos;
    local float Speed, SpreadRad;
    local rotator VelRot, BlobRot;
    local int i, TotalBalls, TotalBlobs;

    
    MyTeam = 4;

    if (Level.Game != None && Level.Game.bTeamGame
    && Killer != None && Killer.PlayerReplicationInfo != None && Victim.PlayerReplicationInfo != None)
    {
        MyTeam = Killer.PlayerReplicationInfo.Team;
    }

    

    if (Victim == None)
    {
        Destroy();
        return;
    }

    // 1. Mid-air hit bonus mesh FX
    AirHitFX = Spawn(class'tigAirHit',,, Location, Rotation);
    if (AirHitFX != None)
        AirHitFX.SetTeam(MyTeam);

    // 2. Extra gibs/carcass matching the victim class
    Victim.SpawnGibbedCarcass();

    // 3. Audio cue
    if (tigMedHit != None)
        Victim.PlaySound(tigMedHit, SLOT_None, 1.0);

    // 4. Random tigWallBlob burst at the hit location (4 to 8, DrawScale <= 0.5)
    TotalBlobs = MinWallBlobs + Rand(ExtraWallBlobs + 1);
    for (i = 0; i < TotalBlobs; i++)
    {
        BlobRot.Pitch = Rand(65536);
        BlobRot.Yaw   = Rand(65536);
        BlobRot.Roll  = Rand(65536);

        Blob = Spawn(class'tigWallBlob',,, Location + VRand() * 8.0, BlobRot);
        if (Blob != None)
        {
            Blob.DrawScale = FClamp(0.25 + FRand() * 0.25, 0.1, 0.5);
            Blob.SetTeam(MyTeam);
        }
    }

    // 5. Victim trajectory base for trail balls
    BaseVel = Victim.Velocity;
    Speed = VSize(BaseVel);
    if (Speed < 50.0)
    {
        BaseVel = vect(0, 0, 100);
        Speed = 100.0;
    }

    SpreadRad = MaxSpreadDeg * 182.044; // 65536 / 360
    TotalBalls = MinGlowBalls + Rand(ExtraGlowBalls + 1); // 15 to 20

    for (i = 0; i < TotalBalls; i++)
    {
        // Random position within a sphere around the victim
        SpawnPos = Location + VRand() * (FRand() * SpawnRadius);

        VelRot = rotator(BaseVel);
        VelRot.Pitch += (FRand() * 2.0 - 1.0) * SpreadRad;
        VelRot.Yaw   += (FRand() * 2.0 - 1.0) * SpreadRad;
        VelRot.Roll   = Rand(65536);

        Dir = vector(VelRot);
        Ball = Spawn(class'tigAirGlowBall',,, SpawnPos, VelRot);
        if (Ball != None)
        {
            Ball.Velocity = Dir * (Speed * (0.75 + FRand() * 0.45));
            Ball.SetTeam(MyTeam);

            Ball.DrawScale = 0.1 + FRand() * 0.5;
        }
    }

    LifeSpan = 0.05;
}

defaultproperties
{
    RemoteRole=ROLE_SimulatedProxy
    bHidden=True
    DrawType=DT_None
    MinGlowBalls=15
    ExtraGlowBalls=5
    MinWallBlobs=4
    ExtraWallBlobs=4
    SpawnRadius=48.000000
    MaxSpreadDeg=5.000000
    tigMedHit=Sound'TeamInsta.Arghg.tigRailgunFire'
    LifeSpan=0.200000
}
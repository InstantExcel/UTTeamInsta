//=============================================================================
// tigWeapon.
//=============================================================================
class tigWeapon extends SuperShockRifle config(user);

var config bool bPerfectAim;

var byte MyTeam;
var Sound BigSplodSound;
var Sound TigShootSound;
var Sound FriendlyFireSound;
var Sound tigSmallHit;
var Sound tigMedHit;
var Sound tigRicochet;

var Texture WeaponSkins[5];
var tigFXring MyRingFx;
var tigTeamKill TeamKillMesh;
var tigNoGoreKill ShadowMesh;
var tigNoGoreKillParticle ShadowMeshPtl;
var tigEffect SplodBlobFx;
var tigEffect AirHitFX;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    MultiSkins[0] = Texture'TeamInsta.Skins.GunSknOctMetal';
}

simulated function UpdateTeamSkins()
{
    local byte NewTeam;

    NewTeam = GetOwnerTeam();
    if (NewTeam != MyTeam)
    {
        MyTeam = NewTeam;
        MultiSkins[0] = Texture'TeamInsta.Skins.GunSknOctMetal';
        MultiSkins[1] = WeaponSkins[MyTeam];
        MultiSkins[2] = WeaponSkins[MyTeam];
    }
}

function GiveTo(Pawn Other)
{
    Super.GiveTo(Other);
    UpdateTeamSkins();
}

simulated function Tick(float DeltaTime)
{
    Super.Tick(DeltaTime);
    if (Owner != None && Level.NetMode != NM_DedicatedServer)
        UpdateTeamSkins();
}

simulated function byte GetOwnerTeam()
{
    local Pawn P;

    P = Pawn(Owner);
    if (P != None && P.PlayerReplicationInfo != None)
    {
        if (Level.Game != None && Level.Game.bTeamGame)
        {
            if (P.PlayerReplicationInfo.Team <= 3)
                return P.PlayerReplicationInfo.Team;
        }
    }

    return 4;
}

function TraceFire( float Accuracy )
{
    local vector HitLocation, HitNormal, StartTrace, EndTrace, X, Y, Z;
    local actor Other;
    local Pawn PawnOwner;

    PawnOwner = Pawn(Owner);
    Owner.MakeNoise(PawnOwner.SoundDampening);
    GetAxes(PawnOwner.ViewRotation, X, Y, Z);

    MyTeam = GetOwnerTeam();

    StartTrace = PawnOwner.Location + PawnOwner.Eyeheight * vect(0,0,1);

    if ( bPerfectAim && PawnOwner.IsA('PlayerPawn') )
    {
        X = vector(PawnOwner.ViewRotation);
    }
    else
    {
        X = vector(PawnOwner.AdjustAim(1000000, StartTrace, 2*AimError, False, False));
    }

    EndTrace = StartTrace + (10000 * X);
    Other = PawnOwner.TraceShot(HitLocation, HitNormal, EndTrace, StartTrace);
    ProcessTraceHit(Other, HitLocation, HitNormal, X, Y, Z);
}

function ProcessTraceHit(Actor Other, Vector HitLocation, Vector HitNormal, Vector X, Vector Y, Vector Z)
{
    local Vector StartTrace;
    local Rotator AimRotation;
    local Pawn Killer, Victim;
    local byte OtherTeam;
    local InstaZapBeam Beam;
    local float HitAngle;
    local float KillerLookZ;
    local ZoneInfo KillerZone;
    local Vector ReflectVector;
    local rotator BaseRot, SpreadRot;
    local int i;
    local tigEffect WallFx;
    local tigEffect MySplod;
    local int j;
    local rotator RandRot;
    local Vector SplodPos;
    local tigWallBlob Blob;
    local rotator BlobRot;
    local int k;
    local vector BeamDir;
    local float BeamLen, Dist;
    local tigAmbientBeam AmbBeam;

    Killer = Pawn(Owner);
    Victim = Pawn(Other);

    StartTrace = Owner.Location + CalcDrawOffset() + (FireOffset.X + 20) * X + FireOffset.Y * Y + FireOffset.Z * Z;
    AimRotation = Pawn(Owner).ViewRotation;
    HitAngle = X Dot HitNormal;

    if ( Victim != None && Victim.PlayerReplicationInfo != None )
    {
        AirHitFX = Spawn(class'tigHitBoomSplod', Victim,, Victim.Location, Victim.Rotation);
        AirHitFX.SetTeam(MyTeam);
        ShadowMesh = Spawn(class'tigNoGoreKill', Victim,, Victim.Location, Victim.Rotation);
        ShadowMeshPtl = Spawn(class'tigNoGoreKillParticle', Victim,, Victim.Location, Victim.Rotation);
    }

    if (Killer != None && Killer.Region.Zone != None)
    {
        KillerZone = Killer.Region.Zone;
        if (KillerZone != None && KillerZone.bPainZone && KillerZone.DamagePerSec > 0)
        {
            KillerLookZ = Vector(Killer.ViewRotation).Z;
            if (KillerLookZ < -0.3)
            {
                MySplod = Spawn(class'TigSplodBlob', Killer,, Killer.Location, Killer.Rotation);
                MySplod.SetTeam(MyTeam);

                for (j = 0; j < 3 + Rand(2); j++)
                {
                    RandRot.Yaw = Rand(65536);
                    RandRot.Pitch = 0;
                    RandRot.Roll = 0;

                    SplodPos = Killer.Location + Vector(RandRot) * 256.0;
                    SplodPos.Z = Killer.Location.Z;

                    MySplod = Spawn(class'TigSplodBlob', Killer,, SplodPos, Killer.Rotation);
                    MySplod.DrawScale = MySplod.DrawScale * 4.5;
                    MySplod.SetTeam(MyTeam);
                }

                Killer.SetPhysics(PHYS_Falling);
                Killer.Velocity = vect(0,0,1500);
                Killer.TakeDamage(4000, Killer, Killer.Location, vect(0,0,2000), 'RedeemerDeath');
                Killer.SpawnGibbedCarcass();
                Killer.SpawnGibbedCarcass();
                Killer.SpawnGibbedCarcass();
                Killer.PlaySound(BigSplodSound, SLOT_None, 4.0,, 1200.0);
                return;
            }
        }
    }

    if( Other == None )
    {
        HitNormal = -X;
        HitLocation = Owner.Location + X*10000.0;
    }
    else if ( Other != None && !Other.bIsPawn )
    {
        for (k = 0; k < 2 + Rand(3); k++) // spawns 2 to 4 blobs randomly
        {
            BlobRot = rotator(HitNormal);
            BlobRot.Pitch += Rand(7281) - 3640; // +/- 20 degrees
            BlobRot.Yaw   += Rand(7281) - 3640; // +/- 20 degrees

            Blob = Spawn(class'tigWallBlob',,, HitLocation + HitNormal * 4, BlobRot);
            if (Blob != None)
                Blob.SetTeam(MyTeam);
        }
        // :: Do scorch mark!! ::
        if ( Level.NetMode != NM_DedicatedServer )
            Spawn(class'tigWallMark',,, HitLocation, rotator(HitNormal));

        SplodBlobFx = Spawn(class'TigSplodBlob', Killer,, HitLocation, rotator(HitNormal));
        SplodBlobFx.SetTeam(MyTeam);
        SplodBlobFx.DrawScale = 0.99;

        if (HitAngle < -0.99)
        {
            //AirHitFX = Spawn(Class'tigAirHit',,, HitLocation + HitNormal * 8, rotator(HitNormal));
            //AirHitFX.SetTeam(MyTeam);
            //AirHitFX.DrawScale = 0.55;
        }
        else
        {
            ReflectVector = X - 2.0 * (X Dot HitNormal) * HitNormal;
            BaseRot = rotator(ReflectVector);

            Beam = Spawn(class'InstaZapBeam', Killer,, HitLocation + HitNormal * 4, BaseRot);
            if (Beam != None)
            {
                Beam.Instigator = Killer;
                Beam.Velocity = Vector(BaseRot) * Beam.Speed;
                Beam.SetTeam(MyTeam);
                Beam.SetSpeedPCT(90 + frand() * 20);
            }

            for (i = 0; i < 4; i++)
            {
                SpreadRot = BaseRot;
                SpreadRot.Pitch += (FRand() * 5460) - 2730;
                SpreadRot.Yaw   += (FRand() * 5460) - 2730;
                SpreadRot.Roll  += Rand(65535);

                Beam = Spawn(class'InstaZapBeam', Killer,, HitLocation + HitNormal * 4, SpreadRot);
                if (Beam != None)
                {
                    Beam.Instigator = Killer;
                    Beam.SetTeam(MyTeam);
                    Beam.SetSpeedPCT(80.0000 + FRand() * 40.0000);
                }
            }
        }
    }

    SpawnEffect(HitLocation, StartTrace);

    if ( Level.NetMode != NM_DedicatedServer )
    {
        BeamDir = Normal(HitLocation - StartTrace);
        BeamLen = VSize(HitLocation - StartTrace);

        for ( Dist = 0.0; Dist <= BeamLen; Dist += 1024.0 )
        {
            AmbBeam = Spawn(class'tigAmbientBeam',,, StartTrace + BeamDir * Dist, rotator(BeamDir));
            if ( AmbBeam != None )
                AmbBeam.SetTeam(MyTeam);
        }
    }

    if( Victim != None )
    {
        MyRingFx = Spawn(class'tigFXring',,, HitLocation + HitNormal * 2, rotator(HitNormal));
        MyRingFx.SetTeam(MyTeam);
    }

    if (Level.Game != None && Level.Game.bTeamGame)
    {
        if (Killer != None && Victim != None && Killer.PlayerReplicationInfo != None && Victim.PlayerReplicationInfo != None)
        {
            OtherTeam = Victim.PlayerReplicationInfo.Team;
            if (MyTeam == OtherTeam && MyTeam <= 3)
            {
                TeamKillMesh = Spawn(class'tigTeamKill', Victim,, Victim.Location, Victim.Rotation);
                if (TeamKillMesh != None)
                {
                    TeamKillMesh.SetTeam(MyTeam);
                }
            }
        }
    }

    if( Victim != None && Victim.Physics == PHYS_Falling )
    {
        AirHitFX = Spawn(Class'tigAirHit',,, HitLocation + HitNormal * 8, rotator(HitNormal));
        AirHitFX.SetTeam(MyTeam);
        Victim.SpawnGibbedCarcass();
        Victim.PlaySound(tigMedHit, SLOT_None, 1.0);
    }

    if( !Other.bIsPawn )
    {
        AirHitFX = Spawn(Class'tigSplatSmall',,, HitLocation, rotator(HitNormal));
        AirHitFX.SetTeam(MyTeam);

        WallFx = Spawn(Class'TeamInsta.tigHitWall',,, HitLocation + HitNormal * 0.125, rotator(HitNormal));
        WallFx.SetTeam(MyTeam);
    }

    if( Other != self && Other != Owner && Other != None )
    {
        Other.TakeDamage(HitDamage, Pawn(Owner), HitLocation, 60000.0 * X, MyDamageType);
    }
}

function SpawnEffect(vector HitLocation, vector SmokeLocation)
{
    local tigShockBeam Smoke;
    local Vector DVector, SpawnLoc;
    local int NumPoints;
    local rotator SmokeRotation;
    local float TargetDistance, RequiredScale;
    local tigBeamLong LongBeam;

    MyTeam = GetOwnerTeam();

    DVector = HitLocation - SmokeLocation;
    TargetDistance = VSize(DVector);

    if (TargetDistance < 1.0)
        return;

    SmokeRotation = rotator(DVector);

    NumPoints = TargetDistance / 135.0;
    if (NumPoints >= 1)
    {
        SmokeRotation.Roll = Rand(65535);
        Smoke = Spawn(class'tigShockBeam',,, SmokeLocation, SmokeRotation);
        Smoke.SetTeam(MyTeam);
        if (Smoke != None)
        {
            Smoke.MoveAmount = DVector / NumPoints;
            Smoke.NumPuffs = NumPoints - 1;
        }
    }

    RequiredScale = (TargetDistance / 256.0) * 1.26;
    SpawnLoc = SmokeLocation + (Normal(DVector) * (TargetDistance * 0.5));

    LongBeam = Spawn(class'tigBeamLong',,, SpawnLoc, SmokeRotation);

    if (LongBeam != None)
    {
        LongBeam.DrawScale = RequiredScale;
        LongBeam.SetTeam(MyTeam);
    }
}

function BecomePickup()
{
    Super.BecomePickup();
    Mesh = PickupViewMesh;
}

defaultproperties
{
      WeaponSkins(0)=Texture'TeamInsta.Skins.octgun_glass_n00'
      WeaponSkins(1)=Texture'TeamInsta.Skins.octgun_glass_n01'
      WeaponSkins(2)=Texture'TeamInsta.Skins.octgun_glass_n02'
      WeaponSkins(3)=Texture'TeamInsta.Skins.octgun_glass_n03'
      WeaponSkins(4)=Texture'TeamInsta.Skins.octgun_glass_n04'
      MultiSkins(0)=Texture'TeamInsta.Skins.GunSknOctMetal'
      MultiSkins(1)=Texture'TeamInsta.Skins.octgun_glass_n04'
      MultiSkins(2)=Texture'TeamInsta.Skins.octgun_glass_n04'
      MyTeam=4
      Mesh=LodMesh'TeamInsta.TIGnPlayerNew'
      WeaponFireOffset=(X=0,Y=0,Z=5)
      PlayerViewMesh=LodMesh'TeamInsta.jrmgunOctfst'
      PlayerViewOffset=(X=2,Y=-7,Z=-10)
      PlayerViewScale=0.5
      PickupViewMesh=LodMesh'TeamInsta.jrmgunOctthd'
      PickupViewScale=1
      ThirdPersonMesh=LodMesh'TeamInsta.jrmgunOctthd'
      ThirdPersonScale=1
      StatusIcon=Texture'TeamInsta.Skins.teamesricon'
      BigSplodSound=Sound'TeamInsta.Arghg.BigSplosm'
      TigShootSound=Sound'TeamInsta.Arghg.TigShootFx'
      FireSound=Sound'TeamInsta.Arghg.TigShootFx'
      SelectSound=Sound'TeamInsta.Arghg.tigSelectSound'
      FriendlyFireSound=Sound'TeamInsta.Arghg.TeamFFHit'
      tigMedHit=Sound'TeamInsta.Arghg.tigMedHit'
      tigSmallHit=Sound'TeamInsta.Arghg.tigSmallHit'
      tigRicochet=Sound'TeamInsta.Arghg.tigRicochet'
}
//=============================================================================
// InstaGibDM.
// The ultimate skill test.
//=============================================================================
class tigMutTeamInstaGib expands InstaGibDM;

var() class<LocalMessage> BonusMsgClass;

var() float LongShotDist;
var() int LongShotBonus;

var() float PointBlankDist;
var() float PointBlankMinSpeed;
var() float PointBlankArc;
var() int PointBlankBonus;
var() int DeathFromAboveBonus;
var() int DeathFromBelowBonus;
var() float DeathFromBelowArc;
var() float DeathFromBelowMinDepth;
var() float TailgaterDist;
var() float TailgaterArc;
var() int TailgaterBonus;

var() float SkeetArc;
var() float SkeetMinHeight;
var() float SkeetMaxKillerSpeed;
var() float SkeetScreenSpeed;
var() int SkeetBonus;
var() int WeaselBonus;
var int MyBonusNumber;

var Pawn CachedVictim;
var Pawn CachedKiller;
var float CachedTime;

var vector VictimVelocity;
var vector VictimLocation;
var rotator VictimRotation;
var EPhysics VictimPhysics;
var float VictimHeight;

var vector KillerVelocity;
var vector KillerLocation;
var rotator KillerRotation;
var EPhysics KillerPhysics;
var float KillerHeight;

var texture SplosmColour[4];

var Sound BigSplodSound;
var Sound TigShootSound;
var() Sound InstaBonusSound;

function PostBeginPlay()
{
    Super.PostBeginPlay();

    AddToPackageMap("TeamInsta");

    if( Level.bStartup && Role == ROLE_Authority )
    {
        Spawn(Class'tigNotifyHUD');
        Spawn(Class'tigNotifyVoice');
    }
}

function MutatorTakeDamage( out int ActualDamage, Pawn Victim, Pawn InstigatedBy, out vector HitLocation, out Vector Momentum, name DamageType )
{
    if( ActualDamage > 0
    &&  Victim != None
    &&  Victim.Health > 0
    &&  Victim.PlayerReplicationInfo != None
    &&  InstigatedBy != None
    &&  InstigatedBy.PlayerReplicationInfo != None
    &&  tigWeapon(InstigatedBy.Weapon) != None
    && (InstigatedBy.PlayerReplicationInfo != Victim.PlayerReplicationInfo || !Level.Game.bTeamGame )
    ){
        CachedVictim = Victim;
        CachedKiller = InstigatedBy;
        CachedTime = Level.TimeSeconds;

        VictimVelocity = CachedVictim.Velocity;
        VictimLocation = CachedVictim.Location;
        VictimRotation = CachedVictim.Rotation;
        VictimPhysics = CachedVictim.Physics;
        VictimHeight = CachedVictim.CollisionHeight;

        KillerVelocity = CachedKiller.Velocity;
        KillerLocation = CachedKiller.Location;
        KillerRotation = CachedKiller.Rotation;
        KillerPhysics = CachedKiller.Physics;
        KillerHeight = CachedKiller.CollisionHeight;
    }

    Super.MutatorTakeDamage( ActualDamage, Victim, InstigatedBy, HitLocation, Momentum, DamageType );
}

final function float ConvertArc( float f )
{
    return Cos((f / 360) * pi);
}

//=============================================================================
// ScoreKill.
//=============================================================================
function ScoreKill( Pawn Killer, Pawn Victim )
{
    local float Dist, HorizDist, VertDist, KillerSpeed, VictimSpeed, VertHorizRatio;
    local float LocTailgaterAngle, LocPointBlankAngle, LocSkeetAngle;
    local float ClosingSpeed, SkeetDiff, BehindDot;
    local float FloorDist, VictimHorizSpeed, BelowDepth;
    local vector Delta, Delta2D, Dir, ScreenVel, KX, KY, KZ;
    local vector DirToVictim, VictimFacingDir, VictimFeetLocation;
    local vector HitLoc, HitNorm, FloorTraceEnd, VictimVel2D;
    local rotator UpRot;
    local Actor FloorActor;
    local tigEffectBigHit MyBigEffect;
    local TigSplodBlob MyBigBlob;
    local tigAirKillFX AirFX;
    local byte MyTeam;
    local bool bIsBonusKill;
    local string debugBonusText;

    bIsBonusKill = False;
    MyBonusNumber = 255;
    debugBonusText = "Unknown";

    if ( Killer != None && Killer.PlayerReplicationInfo != None )
        MyTeam = class'tigEffect'.static.ClampTeam(Killer.PlayerReplicationInfo.Team);
    else
        MyTeam = 4;

    UpRot.Pitch = 16384;
    UpRot.Yaw   = 0;
    UpRot.Roll  = 0;

    if ( Killer != None
    &&   CachedKiller == Killer
    &&   CachedVictim == Victim
    &&   CachedTime == Level.TimeSeconds )
    {
        CachedKiller = None;
        CachedVictim = None;
        CachedTime   = -1;

        if ( KillerVelocity == vect(0,0,0) )
            KillerVelocity = vector(KillerRotation);
        if ( VictimVelocity == vect(0,0,0) )
            VictimVelocity = vector(VictimRotation);

        // -----------------------------------------------------------------
        // Geometry & Velocity Setup
        // -----------------------------------------------------------------
        GetAxes(KillerRotation, KX, KY, KZ);

        Delta   = VictimLocation - KillerLocation;
        Delta2D = Delta;
        Delta2D.Z = 0;
        HorizDist = VSize(Delta2D);

        VertDist = Abs(Delta.Z);
        if ( VertDist > 0.0 )
            VertHorizRatio = HorizDist / VertDist;
        else
            VertHorizRatio = 0.0;

        Dir         = Normal(Delta);
        BelowDepth  = VictimLocation.Z - KillerLocation.Z;
        Dist        = VSize(Delta);
        KillerSpeed = VSize(KillerVelocity);
        VictimSpeed = VSize(VictimVelocity);

        FloorTraceEnd   = VictimLocation;
        FloorTraceEnd.Z -= 256;
        FloorActor      = Trace(HitLoc, HitNorm, FloorTraceEnd, VictimLocation, False);
        if ( FloorActor != None )
            FloorDist = (VictimLocation.Z - VictimHeight) - HitLoc.Z;
        else
            FloorDist = 9999;

        VictimVel2D      = VictimVelocity;
        VictimVel2D.Z    = 0;
        VictimHorizSpeed = VSize(VictimVel2D);

        LocTailgaterAngle  = Normal(KillerVelocity) dot Normal(VictimVelocity);
        LocPointBlankAngle = -(Normal(KillerVelocity) dot Normal(VictimVelocity));
        ClosingSpeed       = (KillerVelocity - VictimVelocity) dot Dir;
        LocSkeetAngle      = Abs(KY dot Normal(VictimVelocity));
        ScreenVel          = VictimVelocity << KillerRotation;
        SkeetDiff          = (VictimLocation.Z - VictimHeight) - (KillerLocation.Z + KillerHeight);

        DirToVictim     = Normal(Victim.Location - Killer.Location);
        VictimFacingDir = Vector(Victim.Rotation);
        BehindDot       = VictimFacingDir dot DirToVictim;

        // -----------------------------------------------------------------
        // Mid-Air Kill FX (runs for any airborne victim)
        // -----------------------------------------------------------------
        if ( VictimPhysics == PHYS_Falling )
        {
            AirFX = Spawn(class'tigAirKillFX',,, VictimLocation, VictimRotation);
            if ( AirFX != None )
                AirFX.InitAirKill(Victim, MyTeam);
        }

        // -----------------------------------------------------------------
        // 1. LongShot (Bonus 2)
        // -----------------------------------------------------------------
        if ( Dist > LongShotDist )
        {
            Killer.PlayerReplicationInfo.Score += LongShotBonus;
            debugBonusText = "LongShot";
            bIsBonusKill   = True;
            MyBonusNumber  = 2;
        }
        // -----------------------------------------------------------------
        // 2. PointBlank (Bonus 1)
        // -----------------------------------------------------------------
        else if ( VictimPhysics == PHYS_Falling
        &&        KillerPhysics == PHYS_Falling
        &&        Dist < PointBlankDist
        &&        KillerSpeed > PointBlankMinSpeed
        &&        VictimSpeed > PointBlankMinSpeed
        &&        LocPointBlankAngle > ConvertArc(PointBlankArc)
        &&        ClosingSpeed > 0 )
        {
            Killer.PlayerReplicationInfo.Score += PointBlankBonus;
            debugBonusText = "PointBlank";
            bIsBonusKill   = True;
            MyBonusNumber  = 1;
        }
        // -----------------------------------------------------------------
        // 3. TailGate (Bonus 0)
        // -----------------------------------------------------------------
        else if ( VictimPhysics == PHYS_Falling
        &&        KillerPhysics == PHYS_Falling
        &&        Killer != Victim
        &&        Dist < TailgaterDist
        &&        LocTailgaterAngle > ConvertArc(TailgaterArc) )
        {
            Killer.PlayerReplicationInfo.Score += TailgaterBonus;
            debugBonusText = "TailGate";
            bIsBonusKill   = True;
            MyBonusNumber  = 0;
        }
        // -----------------------------------------------------------------
        // 4. SkeetShoot (Bonus 3)
        // -----------------------------------------------------------------
        else if ( VictimPhysics == PHYS_Falling
        &&        KillerPhysics == PHYS_Walking
        &&        SkeetDiff > SkeetMinHeight
        &&        KillerSpeed < SkeetMaxKillerSpeed
        &&        LocSkeetAngle > ConvertArc(SkeetArc)
        &&        Abs(ScreenVel.Y) > SkeetScreenSpeed )
        {
            Killer.PlayerReplicationInfo.Score += SkeetBonus;
            debugBonusText = "SkeetShoot";
            bIsBonusKill   = True;
            MyBonusNumber  = 3;
        }
        // -----------------------------------------------------------------
        // 5. Death From Above (Bonus 4)
        // -----------------------------------------------------------------
        else if ( KillerPhysics == PHYS_Falling
        &&        Abs(VictimLocation.Z - KillerLocation.Z) > 128
        &&        VictimHorizSpeed < 50
        &&        KillerVelocity.Z < -40
        &&        HorizDist < 1024 )
        {
            Killer.PlayerReplicationInfo.Score += DeathFromAboveBonus;
            debugBonusText = "DeathAbove";
            bIsBonusKill   = True;
            MyBonusNumber  = 4;

            Killer.Velocity.Z -= 600.0;
            if ( Killer.Velocity.Z < -100 )
                Killer.Velocity.Z = -100;

            VictimFeetLocation   = VictimLocation;
            VictimFeetLocation.Z -= Victim.CollisionHeight;
            MyBigEffect = Spawn(class'tigEffectBigHit',,, VictimFeetLocation, UpRot);
            if ( MyBigEffect != None )
                MyBigEffect.SetTeam(MyTeam);
        }
        // -----------------------------------------------------------------
        // 6. WeaselMaxxing (Bonus 5)
        // -----------------------------------------------------------------
        else if ( KillerPhysics == PHYS_Walking
        &&        VictimPhysics == PHYS_Walking
        &&        HorizDist < 150
        &&        KillerSpeed < 4
        &&        VictimSpeed < 25
        &&        Abs(VictimLocation.Z - KillerLocation.Z) < 128
        &&        BehindDot > 0.75 )
        {
            Killer.PlayerReplicationInfo.Score += WeaselBonus;
            debugBonusText = "WeaselMaxxing!!";
            bIsBonusKill   = True;
            MyBonusNumber  = 5;
        }
        // -----------------------------------------------------------------
        // 7. Death From Below (Bonus 6)
        // -----------------------------------------------------------------
        else if ( BelowDepth >= DeathFromBelowMinDepth
        &&        HorizDist <= BelowDepth * Tan((DeathFromBelowArc / 360) * pi) )
        {
            Killer.PlayerReplicationInfo.Score += DeathFromAboveBonus;
            debugBonusText = "DeathBelow";
            bIsBonusKill   = True;
            MyBonusNumber  = 6;

            MyBigBlob = Spawn(class'TigSplodBlob', Killer,, Victim.Location, Victim.Rotation);
            if ( MyBigBlob != None )
            {
                MyBigBlob.Instigator = Killer;
                MyBigBlob.SetTeam(MyTeam);
            }
        }

        // -----------------------------------------------------------------
        // Bonus Notifications
        // -----------------------------------------------------------------
        if ( bIsBonusKill )
        {
            if ( Killer != None && Killer.IsA('PlayerPawn') )
                Killer.ReceiveLocalizedMessage(BonusMsgClass, MyBonusNumber);

            if ( Victim != None && Victim.IsA('PlayerPawn') )
                Victim.ReceiveLocalizedMessage(BonusMsgClass, MyBonusNumber);
        }

        // -----------------------------------------------------------------
        // Debug Log
        // -----------------------------------------------------------------
        Log( "ScoreKill"
            @ "[" $ Level.Year $ "-" $ Level.Month $ "-" $ Level.Day @ Level.Hour $ ":" $ Level.Minute $ "]"
            @ "[" $ Level.GetURLMap() $ "]"
            @ Level.TimeSeconds
            @ "K=[" $ Killer.GetHumanName()
                $ ", S="  $ int(VSize(KillerVelocity))
                $ ", P="  $ KillerPhysics
                $ ", KV=" $ KillerVelocity
                $ ", KL=" $ KillerLocation
                $ ", KR=" $ KillerRotation $ "]"
            @ "V=[" $ Victim.GetHumanName()
                $ ", S="  $ int(VSize(VictimVelocity))
                $ ", P="  $ VictimPhysics
                $ ", VV=" $ VictimVelocity
                $ ", VL=" $ VictimLocation
                $ ", VR=" $ VictimRotation $ "]"
            @ "D="     $ Dist
            @ "DZ="    $ Abs(VictimLocation.Z - KillerLocation.Z)
            @ "HD="    $ HorizDist
            @ "BD="    $ BehindDot
            @ "PA="    $ LocPointBlankAngle
            @ "TA="    $ LocTailgaterAngle
            @ "SA="    $ LocSkeetAngle
            @ "VY="    $ int(ScreenVel.Y)
            @ "SD="    $ int(SkeetDiff)
            @ "Bonus=" $ debugBonusText
        );
    }

    Super.ScoreKill(Killer, Victim);
}

auto state RegisterDamageMutator
{
Begin:
    Level.Game.RegisterDamageMutator(self);
    GotoState('');
}

defaultproperties
{
      bReplicateInstigator=True
      bNetSpecial=True
      RemoteRole=ROLE_SimulatedProxy
      bAlwaysRelevant=False
      BonusMsgClass=Class'TeamInsta.tigBonusMessage'
      LongShotDist=2560.000000
      LongShotBonus=3
      PointBlankDist=384.000000
      PointBlankMinSpeed=300.000000
      PointBlankArc=60.000000
      PointBlankBonus=2
      TailgaterDist=512.000000
      TailgaterArc=60.000000
      TailgaterBonus=1
      SkeetArc=180.000000
      SkeetMinHeight=64.000000
      SkeetMaxKillerSpeed=100.000000
      SkeetScreenSpeed=200.000000
      SkeetBonus=1
      DeathFromAboveBonus=1
      DeathFromBelowBonus=8000
      DeathFromBelowArc=30.000000
      DeathFromBelowMinDepth=256.000000
      WeaselBonus=5
      CachedVictim=None
      CachedKiller=None
      CachedTime=0.000000
      VictimVelocity=(X=0.000000,Y=0.000000,Z=0.000000)
      VictimLocation=(X=0.000000,Y=0.000000,Z=0.000000)
      VictimRotation=(Pitch=0,Yaw=0,Roll=0)
      VictimPhysics=PHYS_None
      VictimHeight=0.000000
      KillerVelocity=(X=0.000000,Y=0.000000,Z=0.000000)
      KillerLocation=(X=0.000000,Y=0.000000,Z=0.000000)
      KillerRotation=(Pitch=0,Yaw=0,Roll=0)
      KillerPhysics=PHYS_None
      KillerHeight=0.000000
      WeaponName="tigWeapon"
      DefaultWeapon=Class'TeamInsta.tigWeapon'
      BigSplodSound=Sound'TeamInsta.Arghg.BigSplosm'
      TigShootSound=Sound'TeamInsta.Arghg.TigShootFx'
      InstaBonusSound=Sound'Botpack.CTF.CaptureSound'
}

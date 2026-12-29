//=============================================================================
// tigMutTeamInstaGib.uc
// The ultimate skill test.
//=============================================================================
class tigMutTeamInstaGib expands InstaGibDM;

var() class<LocalMessage> BonusMsgClass;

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

    // ::  Mutator Settings.. 
    class'tigSettings'.static.StaticSaveConfig();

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
        CachedTime   = Level.TimeSeconds;

        VictimVelocity = CachedVictim.Velocity;
        VictimLocation = CachedVictim.Location;
        VictimRotation = CachedVictim.Rotation;
        VictimPhysics  = CachedVictim.Physics;
        VictimHeight   = CachedVictim.CollisionHeight;

        KillerVelocity = CachedKiller.Velocity;
        KillerLocation = CachedKiller.Location;
        KillerRotation = CachedKiller.Rotation;
        KillerPhysics  = CachedKiller.Physics;
        KillerHeight   = CachedKiller.CollisionHeight;
    }

    Super.MutatorTakeDamage( ActualDamage, Victim, InstigatedBy, HitLocation, Momentum, DamageType );
}

//=============================================================================
// ScoreKill.
//=============================================================================
function ScoreKill( Pawn Killer, Pawn Victim )
{
    local float Dist, HorizDist, VertDiff;
    local float KillerSpeed, VictimSpeed, VictimHorizSpeed;
    local float VelAlign, ClosingSpeed, BehindDot, SideSpeed,AimVsVelDot;
    local vector Delta, Dir, KVelDir, VVelDir, KX, KY, KZ;
    local vector VictimFeetLocation;
    local rotator UpRot;
    local tigEffectBigHit MyBigEffect;
    local TigSplodBlob MyBigBlob;
    local tigAirKillFX AirFX;
    local byte MyTeam;
    local bool bIsBonusKill;
    local string debugBonusText;
    local vector KVelXY, VVelXY;
    local float VelAlignXY;
    

    local tigSpiralStormFX StormFX; // :: For Death from Below or WeaselMaxxing !!  
    local TigSpiralLarge SpiralL;
    local TigSpiralSmall SpiralS;

    bIsBonusKill   = False;
    MyBonusNumber  = 255;
    debugBonusText = "None";

    if ( Killer != None && Killer.PlayerReplicationInfo != None )
        MyTeam = class'tigEffect'.static.ClampTeam(Killer.PlayerReplicationInfo.Team);
    else
        MyTeam = 4;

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
        // Core Metrics (Cones, Relative Velocity & Facing)
        // -----------------------------------------------------------------
        GetAxes(KillerRotation, KX, KY, KZ);

        

        Delta            = VictimLocation - KillerLocation;
        Dist             = VSize(Delta);
        Dir              = Normal(Delta); // Killer -> Victim
        VertDiff         = VictimLocation.Z - KillerLocation.Z; // + = victim above, - = killer above
        HorizDist        = Sqrt(Delta.X * Delta.X + Delta.Y * Delta.Y);

        KillerSpeed      = VSize(KillerVelocity);
        VictimSpeed      = VSize(VictimVelocity);
        VictimHorizSpeed = Sqrt(VictimVelocity.X * VictimVelocity.X + VictimVelocity.Y * VictimVelocity.Y);

        KVelDir          = Normal(KillerVelocity);
        VVelDir          = Normal(VictimVelocity);

        VelAlign         = KVelDir dot VVelDir;                 // +1 = same dir (tailgate), -1 = head-on (pointblank)
        ClosingSpeed     = (KillerVelocity - VictimVelocity) dot Dir;
        BehindDot        = Vector(VictimRotation) dot Dir;      // +1 = shooting victim in the back
        SideSpeed        = Abs(VictimVelocity dot KY);          // lateral speed across killer's view

        AimVsVelDot      = KX dot KVelDir; // +1 = aiming forward, 0 = aiming 90 deg left/right, -1 = aiming backward


        // :: Velocity Vector checks for 'point blank' . : :
        KVelXY     = KillerVelocity; KVelXY.Z = 0.0;
        VVelXY     = VictimVelocity; VVelXY.Z = 0.0;
        VelAlignXY = Normal(KVelXY) dot Normal(VVelXY); // -1.0 = dead opposite in XY

        // -----------------------------------------------------------------
        // Mid-Air Kill FX (runs for any airborne victim)
        // -----------------------------------------------------------------
        if ( VictimPhysics == PHYS_Falling )
        {
            AirFX = Spawn(class'tigAirKillFX',,, VictimLocation, VictimRotation);
            if ( AirFX != None )
                AirFX.InitAirKill(Victim,Killer, MyTeam);
        }

        // -----------------------------------------------------------------
        // 1. LongShot (Bonus 2)
        // -----------------------------------------------------------------
        if ( Dist > 2560.0 )
        {
            Killer.PlayerReplicationInfo.Score += 3;
            debugBonusText = "LongShot";
            bIsBonusKill   = True;
            MyBonusNumber  = 2;
        }
        // -----------------------------------------------------------------
        // 2. PointBlank (Bonus 1) — fast head-on game of chicken in mid-air
        //    XY movement within ~5 deg of opposite (cos(175) = -0.996)
        // -----------------------------------------------------------------
        else if ( VictimPhysics == PHYS_Falling
        &&        KillerPhysics == PHYS_Falling
        &&        Dist < 256.0
        &&        KillerSpeed > 780.0
        &&        VictimSpeed > 780.0
        &&        VelAlignXY < -0.996
        &&        ClosingSpeed > 0.0 )
        {
            Killer.PlayerReplicationInfo.Score += 2;
            debugBonusText = "PointBlank";
            bIsBonusKill   = True;
            MyBonusNumber  = 1;
        }
        // -----------------------------------------------------------------
        // 3. TailGate (Bonus 0) — chasing victim in mid-air
        //    VelAlign > 0.866 (~30 deg half-angle / 60 deg total cone)
        // -----------------------------------------------------------------
        else if ( VictimPhysics == PHYS_Falling
        &&        KillerPhysics == PHYS_Falling  
        &&        KillerSpeed > 800.0 ///:: Speed is FASTER than just dodge speed ::: 
        &&        VictimSpeed > 800.0
        &&        Killer != Victim
        &&        Dist < 1024.0
        &&        VelAlign > 0.866 )
        {
            Killer.PlayerReplicationInfo.Score += 1;
            debugBonusText = "TailGate";
            bIsBonusKill   = True;
            MyBonusNumber  = 0;
        }
        // -----------------------------------------------------------------
        // 4. SkeetShoot (Bonus 3) — grounded killer shooting crossing air target
        // -----------------------------------------------------------------
        else if ( VictimPhysics == PHYS_Falling
        &&        KillerPhysics == PHYS_Walking
        &&        ((VictimLocation.Z - VictimHeight) - (KillerLocation.Z + KillerHeight)) > 64.0
        &&        KillerSpeed < 100.0
        &&        SideSpeed > 200.0 )
        {
            Killer.PlayerReplicationInfo.Score += 1;
            debugBonusText = "SkeetShoot";
            bIsBonusKill   = True;
            MyBonusNumber  = 3;
        }
        // -----------------------------------------------------------------
        // 5. Death From Above (Bonus 4) — falling killer strictly above victim
        //    Dir.Z < -0.819 (~35 deg cone straight down onto victim)
        // -----------------------------------------------------------------
        else if ( KillerPhysics == PHYS_Falling
        &&        VertDiff < -128.0
        &&        Dist < 1024.0
        &&        Dir.Z < -0.819
        &&        VictimHorizSpeed < 450.0
        &&        KillerVelocity.Z < -220.0 )
        {
            Killer.PlayerReplicationInfo.Score += 1;
            debugBonusText = "DeathAbove";
            bIsBonusKill   = True;
            MyBonusNumber  = 4;

            Killer.Velocity.Z -= 600.0;
            if ( Killer.Velocity.Z < -100 )
                Killer.Velocity.Z = -100;

            UpRot.Pitch = 16384;
            UpRot.Yaw   = 0;
            UpRot.Roll  = 0;
            VictimFeetLocation   = VictimLocation;
            VictimFeetLocation.Z -= VictimHeight;
            MyBigEffect = Spawn(class'tigEffectBigHit',,, VictimFeetLocation, UpRot);
            if ( MyBigEffect != None )
                MyBigEffect.SetTeam(MyTeam);
        }
        // -----------------------------------------------------------------
        // 6. WeaselMaxxing (Bonus 5) — close stationary backstab
        // -----------------------------------------------------------------
        else if ( KillerPhysics == PHYS_Walking
        &&        VictimPhysics == PHYS_Walking
        &&        HorizDist < 150.0
        &&        KillerSpeed < 90.0
        &&        VictimSpeed < 90.0
        &&        Abs(VertDiff) < 128.0
        &&        BehindDot > 0.75 )
        {
            Killer.PlayerReplicationInfo.Score += 5;
            debugBonusText = "WeaselMaxxing!!";
            bIsBonusKill   = True;
            MyBonusNumber  = 5;
        }
        // -----------------------------------------------------------------
        // 7. Death From Below (Bonus 6) — killer strictly below victim in cone
        //    Dir.Z > 0.966 (~15 deg half-angle / 30 deg total cone straight up)
        // -----------------------------------------------------------------
        else if ( VertDiff > 256.0
        &&        Dir.Z > 0.966 )
        {
            Killer.PlayerReplicationInfo.Score += 8000;
            debugBonusText = "DeathBelow";
            bIsBonusKill   = True;
            MyBonusNumber  = 6;

            MyBigBlob = Spawn(class'TigSplodBlob', Killer,, VictimLocation, VictimRotation);
            if ( MyBigBlob != None )
            {
                MyBigBlob.Instigator = Killer;
                MyBigBlob.SetTeam(MyTeam);
            }
        }

        // -----------------------------------------------------------------
        // 8. SideSwipe (Bonus 7) — close pass in opposite directions,
        //    aiming 45-135 degrees left or right of travel heading
        // -----------------------------------------------------------------
        else if ( 
        VictimPhysics == PHYS_Falling        
        &&        KillerPhysics == PHYS_Falling      
        &&        Dist < 512.0
        &&        KillerSpeed > 100.0
        &&        VictimSpeed > 100.0
        &&        VelAlign < -0.5
        &&        Abs(AimVsVelDot) <= 0.707 )
        {
            Killer.PlayerReplicationInfo.Score += 2;
            debugBonusText = "SideSwipe";
            bIsBonusKill   = True;
            MyBonusNumber  = 7;
        }



        // :: EXTRA FXX :: :

        if (bIsBonusKill && (MyBonusNumber == 5 || MyBonusNumber == 6))
        {


            VictimFeetLocation   = VictimLocation;
            VictimFeetLocation.Z -= VictimHeight;


            StormFX = Spawn(class'tigSpiralStormFX', Killer,, VictimFeetLocation, VictimRotation);
            if (StormFX != None)
                StormFX.InitSpiral(MyTeam);

            UpRot.Pitch = 16384; // Straight up
            UpRot.Yaw   = Rand(65536);
            UpRot.Roll  = 0;

            SpiralL = Spawn(class'TigSpiralLarge', Killer,, VictimFeetLocation, UpRot);
            if (SpiralL != None)
            {
                SpiralL.DrawScale = 4.0 + FRand() * 2.0;
                SpiralL.LifeSpan  = 2.0;
                SpiralL.SetTeam(MyTeam);
            }

            SpiralS = Spawn(class'TigSpiralSmall', Killer,, VictimFeetLocation, UpRot);
            if (SpiralS != None)
            {
                SpiralS.DrawScale = 4.0 + FRand() * 2.0;
                SpiralS.LifeSpan  = 2.0;
                SpiralS.SetTeam(MyTeam);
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
                $ ", S="  $ int(KillerSpeed)
                $ ", P="  $ KillerPhysics
                $ ", KV=" $ KillerVelocity
                $ ", KL=" $ KillerLocation
                $ ", KR=" $ KillerRotation $ "]"
            @ "V=[" $ Victim.GetHumanName()
                $ ", S="  $ int(VictimSpeed)
                $ ", P="  $ VictimPhysics
                $ ", VV=" $ VictimVelocity
                $ ", VL=" $ VictimLocation
                $ ", VR=" $ VictimRotation $ "]"
            @ "D="     $ Dist
            @ "VD="    $ VertDiff
            @ "HD="    $ HorizDist
            @ "DZ="    $ Dir.Z
            @ "BD="    $ BehindDot
            @ "VA="    $ VelAlign
            @ "SS="    $ int(SideSpeed)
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
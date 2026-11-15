//=============================================================================
// InstaGibDM.
// The ultimate skill test.
//=============================================================================
class tigMutTeamInstaGib expands InstaGibDM;


// - Scoring ------------------------------------------------------------------

var() class<LocalMessage> BonusMsgClass;

var() float LongShotDist;
var() int LongShotBonus;

var() float PointBlankDist;
var() float PointBlankMinSpeed;
var() float PointBlankArc;
var() int PointBlankBonus;
var() int DeathFromAboveBonus;
var() int DeathFromBelowBonus;
var() float DeathFromBelowArc;       // full apex angle of the downward cone (degrees)
var() float DeathFromBelowMinDepth;  // killer must be at least this far below victim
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

// - Cache for ScoreKill, unaffected by the damage/dying process --------------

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

// Get variables before damage/dying stuff is applied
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

function ScoreKill( Pawn Killer, Pawn Victim )
{
    local float Dist,HorizDist,VertDist, KillerSpeed, VictimSpeed,VertHorizRatio;
    local vector Delta,Delta2D, Dir, ScreenVel,KX,KY,KZ;
    local float LocTailgaterAngle;
    local float LocPointBlankAngle;
    local float LocSkeetAngle;
    local float ClosingSpeed;
    local float SkeetDiff;
    local string debugBonusText;
    local vector DirToVictim, VictimFacingDir;
    local vector VictimFeetLocation;
    local float BehindDot; // Killer is behind ... 
    local tigEffectBigHit MyBigEffect;
    local TigSplodBlob MyBigBlob;
    local byte MyTeam;
    local rotator UpRot;
    local bool bIsBonusKill;

    local vector HitLoc, HitNorm, FloorTraceEnd, VictimVel2D;
    local Actor FloorActor;
    local float FloorDist, VictimHorizSpeed;
    local float BelowDepth;   // how far below the victim the killer is (positive = below)

    bIsBonusKill =False;  // Start False, true if found ( can be multiple )  ::
    MyBonusNumber=255; // 255 - Unknown or NO bonus :: 


    // Rotator for 'up'
    UpRot.Pitch = 16384; 
    UpRot.Yaw = 0;
    UpRot.Roll = 0;

    debugBonusText="Unknown";
    // local angles are cosinus of radian angle

    if( Killer != None
    &&  CachedKiller == Killer
    &&  CachedVictim == Victim
    &&  CachedTime == Level.TimeSeconds )
    {
        // make sure cached data wont be used again
        CachedKiller = None;
        CachedVictim = None;
        CachedTime = -1;

        // safe velocity for dot calculations
        if( KillerVelocity == vect(0,0,0) )
            KillerVelocity = vector(KillerRotation);
        if( VictimVelocity == vect(0,0,0) )
            VictimVelocity = vector(VictimRotation);

        // init
        GetAxes(KillerRotation,KX,KY,KZ);
        Delta = VictimLocation - KillerLocation;
        Delta2D = VictimLocation - KillerLocation;
        Delta2D.Z = 0;
        HorizDist = VSize(Delta2D);
        Delta2D = VictimLocation - KillerLocation;
        Delta2D.X = 0;
        Delta2D.Y = 0;
        VertDist = VSize(Delta2D);

        VertHorizRatio =HorizDist/VertDist;
        Dir = Normal(Delta);
        BelowDepth = VictimLocation.Z - KillerLocation.Z;
        Dist = VSize(Delta);
        KillerSpeed = VSize(KillerVelocity);
        VictimSpeed = VSize(VictimVelocity);

        // Gap between the victim's feet and whatever is under them
        FloorTraceEnd = VictimLocation;
        FloorTraceEnd.Z -= 256;   // how far down to look
        FloorActor = Trace(HitLoc, HitNorm, FloorTraceEnd, VictimLocation, False);

        if( FloorActor != None )
            FloorDist = (VictimLocation.Z - VictimHeight) - HitLoc.Z;
        else
            FloorDist = 9999;   // nothing within 256uu, so they're in mid-air

        // Horizontal speed only (ignores falling or rising)
        VictimVel2D = VictimVelocity;
        VictimVel2D.Z = 0;
        VictimHorizSpeed = VSize(VictimVel2D);

        LocTailgaterAngle = Normal(KillerVelocity) dot Normal(VictimVelocity); // between velocities
        LocPointBlankAngle = -( Normal(KillerVelocity) dot Normal(VictimVelocity) );
        ClosingSpeed = (KillerVelocity - VictimVelocity) dot Dir;
        //LocPointBlankAngle = -KX dot Normal(VictimVelocity); // between inverted firing dir and victim velocity
        LocSkeetAngle = Abs(KY dot Normal(VictimVelocity)); // between  left/right on killer screen and victim velocity
        ScreenVel = VictimVelocity << KillerRotation; // Victim velocity in screen space
        SkeetDiff = (VictimLocation.Z - VictimHeight) - (KillerLocation.Z + KillerHeight); // Height difference between killer head and victim feet

        DirToVictim = Normal(Victim.Location - Killer.Location);
        VictimFacingDir = Vector(Victim.Rotation);
        BehindDot = VictimFacingDir dot DirToVictim;





        // LongShot, PointBlank and Tailgater are mutually exclusive
        // Sort by bonus points

        // LongShot
        if( Dist > LongShotDist )
        {

            Killer.PlayerReplicationInfo.Score += LongShotBonus;

            debugBonusText="LongShot";
            bIsBonusKill=True;
            MyBonusNumber=2 ;
        }
        // PointBlank: head-on collision course, both airborne and fast
        else if( VictimPhysics == PHYS_Falling
        &&  KillerPhysics == PHYS_Falling
        &&  Dist < PointBlankDist
        &&  KillerSpeed > PointBlankMinSpeed
        &&  VictimSpeed > PointBlankMinSpeed
        &&  LocPointBlankAngle > ConvertArc(PointBlankArc)
        &&  ClosingSpeed > 0
        ){
            Killer.PlayerReplicationInfo.Score += PointBlankBonus;
            debugBonusText="PointBlank";
            bIsBonusKill=True;
            MyBonusNumber=1;
        }
        // Tailgater
        else if( VictimPhysics == PHYS_Falling
        &&  KillerPhysics == PHYS_Falling
        &&  Killer != Victim 
        &&  Dist < TailgaterDist
        &&  LocTailgaterAngle > ConvertArc(TailgaterArc)
        ){
            Killer.PlayerReplicationInfo.Score += TailgaterBonus;
            //Killer.ReceiveLocalizedMessage( BonusMsgClass, 0 );
            debugBonusText="TailGate";
            bIsBonusKill=True;
            MyBonusNumber=0;
        }

        // Skeet shot
        else if( VictimPhysics == PHYS_Falling
        &&  KillerPhysics == PHYS_Walking
        &&  SkeetDiff > SkeetMinHeight
        &&  KillerSpeed < SkeetMaxKillerSpeed
        &&  LocSkeetAngle > ConvertArc(SkeetArc)
        &&  Abs(ScreenVel.Y) > SkeetScreenSpeed
        ){
            Killer.PlayerReplicationInfo.Score += SkeetBonus;
            //Killer.ReceiveLocalizedMessage( BonusMsgClass, 3 );
            debugBonusText="SkeetShoot";
            bIsBonusKill=True;
            MyBonusNumber=3;
        }


        
        //  :: Death from Above oooo :: 
        else  if( KillerPhysics == PHYS_Falling
            &&  HorizDist < 384
            &&  abs(VictimLocation.Z - KillerLocation.Z ) <1024
            &&  abs(VictimLocation.Z - KillerLocation.Z ) > 128
            &&  FloorDist < 64            // victim is on or very near a surface
            &&  VictimHorizSpeed < 50
            &&  KillerVelocity.Z < -888  // AAAAAA falling...
        ){
            Killer.PlayerReplicationInfo.Score += DeathFromAboveBonus;
            //Killer.ReceiveLocalizedMessage( BonusMsgClass, 4 );
            debugBonusText="DeathAbove";
            bIsBonusKill=True;
            MyBonusNumber=4;
            Killer.Velocity.Z = -200.0;


            //

            VictimFeetLocation =VictimLocation;
            VictimFeetLocation.z -=Victim.CollisionHeight;
        MyBigEffect = Spawn(class'tigEffectBigHit',,, VictimFeetLocation, UpRot);
            
           MyTeam= 0;
               if( Killer != None && Killer.PlayerReplicationInfo != None )
                {
                    MyTeam = Killer.PlayerReplicationInfo.Team;
                    if( MyTeam > 3 )
                        MyTeam = 4;
                }
           
           if (MyBigEffect != None)
            {
                MyBigEffect.SetTeam(MyTeam);
            }
        
        
        }


                
        //  :: Death from beHIND ! :: 
        else if( KillerPhysics == PHYS_Walking
        &&  VictimPhysics == PHYS_Walking
        &&  HorizDist < 150 // cLOSE BY
        &&  KillerSpeed < 4
        &&  VictimSpeed < 25
        && Abs(VictimLocation.Z - KillerLocation.Z ) <128
        && BehindDot > 0.75
        
        ){
            Killer.PlayerReplicationInfo.Score += WeaselBonus;
            //Killer.ReceiveLocalizedMessage( BonusMsgClass, 5 );
            debugBonusText="WeaselMaxxing!!";
            bIsBonusKill=True;
            MyBonusNumber=5;
        }

        //  :: Death from Belooowww oooo ::
        // Downward-facing cone with its apex at the victim, rotationally
        // symmetric around the vertical axis. The killer must be at least
        // DeathFromBelowMinDepth below the victim, and their horizontal
        // distance may grow in proportion to depth: HorizDist <= Depth * tan(halfAngle).
        // Arc is the full apex angle, so half angle = Arc/2 degrees.
        else if( BelowDepth >= DeathFromBelowMinDepth
        &&  HorizDist <= BelowDepth * Tan((DeathFromBelowArc / 360) * pi)
        ){
            Killer.PlayerReplicationInfo.Score += DeathFromAboveBonus;
          //  Killer.ReceiveLocalizedMessage( BonusMsgClass, 6 );
          debugBonusText="DeathBelow";
          bIsBonusKill=True;
          MyBonusNumber=6;

          MyBigBlob=Spawn(class'TigSplodBlob', Killer,, Victim.Location, Victim.Rotation);



          if (MyBigBlob != None)
            {
                MyBigBlob.Instigator = Killer;
                MyBigBlob.SetTeam(MyTeam);
            }
  
        }  
        if (bIsBonusKill)
        
        {
            if (Killer != None && Killer.IsA('PlayerPawn'))
            {
                Killer.ReceiveLocalizedMessage(BonusMsgClass, MyBonusNumber);
            }

            if (Victim != None && Victim.IsA('PlayerPawn'))
            {
                Victim.ReceiveLocalizedMessage(BonusMsgClass, MyBonusNumber);
            }
        }
        


        //Log ("JRM AA " @ "Vert:Horiz"  $ VertDist/HorizDist  @ " / " @ " VAR : " $ VertHorizRatio );

                // Debug log
        Log( "ScoreKill"
        @ "[" $ Level.Year $ "-" $ Level.Month $ "-" $ Level.Day @ Level.Hour $ ":" $ Level.Minute $ "]"
            @ "[" $ Level.GetURLMap() $ "]"
            @Level.TimeSeconds
            @"K=["
                $Killer.GetHumanName()
                $", S=" $int( VSize(KillerVelocity))
                $", P="     $KillerPhysics
                $", KV="    $KillerVelocity
                $", KL="    $KillerLocation
                $", KR="    $KillerRotation
            $"]"
            @"V=["
                $Victim.GetHumanName()
                $", S=" $int( VSize(VictimVelocity))
                $", P="  $VictimPhysics
                $", VV=" $VictimVelocity
                $", VL=" $VictimLocation
                $", VR=" $VictimRotation
            $"]"
            @"D=" $Dist
            @"DZ=" $ Abs(VictimLocation.Z - KillerLocation.Z )
            @"HD=" $ HorizDist
            @"BD=" $BehindDot
            @"PA=" $LocPointBlankAngle
            @"TA=" $LocTailgaterAngle
            @"SA=" $LocSkeetAngle
            @"VY=" $int(ScreenVel.Y)
            @"SD=" $int(SkeetDiff)
            @"Bonus="$debugBonusText
  
            );


    }

    Super.ScoreKill(Killer, Victim);
}

// Register at the end of first tick, to get first place in line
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
    InstaBonusSound =Sound'Botpack.CTF.CaptureSound'


      
}

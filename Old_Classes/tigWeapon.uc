//=============================================================================
// SuperShockRifle.
//=============================================================================


//class tigWeapon extends SuperShockRifle;

class tigWeapon extends SuperShockRifle config(user);


#exec TEXTURE IMPORT NAME=teamesricon FILE=Textures\teamesricon.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=beamskin0 FILE=Textures\beamskin0.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=beamskin1 FILE=Textures\beamskin1.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=beamskin2 FILE=Textures\beamskin2.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=beamskin3 FILE=Textures\beamskin3.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=beamskin4 FILE=Textures\beamskin4.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=tringsk0 FILE=Textures\tringsk0.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=tringsk1 FILE=Textures\tringsk1.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=tringsk2 FILE=Textures\tringsk2.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=tringsk3 FILE=Textures\tringsk3.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=tringsk4 FILE=Textures\tringsk4.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=blingj0 FILE=Textures\blingj0.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=blingj1 FILE=Textures\blingj1.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=blingj2 FILE=Textures\blingj2.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=blingj3 FILE=Textures\blingj3.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=blingj4 FILE=Textures\blingj4.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=bigbling0 FILE=Textures\bigbling0.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=bigbling1 FILE=Textures\bigbling1.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=bigbling2 FILE=Textures\bigbling2.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=bigbling3 FILE=Textures\bigbling3.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=bigbling4 FILE=Textures\bigbling4.pcx GROUP=Skins FLAGS=2

#exec TEXTURE IMPORT NAME=octgun_glass_n00 FILE=Textures\octgun_glass_n00.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=octgun_glass_n01 FILE=Textures\octgun_glass_n01.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=octgun_glass_n02 FILE=Textures\octgun_glass_n03.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=octgun_glass_n03 FILE=Textures\octgun_glass_n02.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=octgun_glass_n04 FILE=Textures\octgun_glass_n05.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=GunSknOctMetal FILE=Textures\GunSknOctMetal.bmp GROUP=Skins FLAGS=2

#exec TEXTURE IMPORT NAME=gun_glass_n00 FILE=Textures\gun_glass_n00.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=gun_glass_n01 FILE=Textures\gun_glass_n01.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=gun_glass_n02 FILE=Textures\gun_glass_n02.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=gun_glass_n03 FILE=Textures\gun_glass_n03.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=gun_glass_n04 FILE=Textures\gun_glass_n04.pcx GROUP=Skins FLAGS=2


//#exec TEXTURE IMPORT NAME=instgnsknj FILE=Textures\instgunskin.bmp GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=gnskn1 FILE=Textures\gnskn1.bmp GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=gnskn2 FILE=Textures\gnskn2.bmp GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=gnskn3 FILE=Textures\gnskn3.bmp GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=gnskn2t_0 FILE=Textures\gnskn2t_0.bmp GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=gnskn2t_1 FILE=Textures\gnskn2t_1.bmp GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=gnskn2t_2 FILE=Textures\gnskn2t_2.bmp GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=gnskn2t_3 FILE=Textures\gnskn2t_3.bmp GROUP=Skins FLAGS=2


#exec MESH IMPORT MESH=NewGunJRM ANIVFILE=Models\CoolGunMeshNew_a.3d DATAFILE=Models\CoolGunMeshNew_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=NewGunJRM X=0 Y=0 Z=0 YAW=64 PITCH=0 ROLL=0


#exec MESH SEQUENCE MESH=NewGunJRM SEQ=All STARTFRAME=0 NUMFRAMES=53
#exec MESH SEQUENCE MESH=NewGunJRM SEQ=Select    STARTFRAME=0  NUMFRAMES=15 RATE=30 GROUP=Select
#exec MESH SEQUENCE MESH=NewGunJRM SEQ=Still     STARTFRAME=15 NUMFRAMES=1
#exec MESH SEQUENCE MESH=NewGunJRM SEQ=Down      STARTFRAME=16 NUMFRAMES=7  RATE=27
#exec MESH SEQUENCE MESH=NewGunJRM SEQ=Still2    STARTFRAME=52 NUMFRAMES=9
#exec MESH SEQUENCE MESH=NewGunJRM SEQ=Fire1     STARTFRAME=30 NUMFRAMES=10  RATE=22
#exec MESH SEQUENCE MESH=NewGunJRM SEQ=Fire2     STARTFRAME=40 NUMFRAMES=10  RATE=22

#exec MESHMAP NEW MESHMAP=NewGunJRM MESH=NewGunJRM
#exec MESHMAP SCALE MESHMAP=NewGunJRM X=0.1 Y=0.1 Z=0.2
//************************* //
// **  Named wrong, is 1st Person Mesh.... 
#exec MESH IMPORT MESH=jrmgunOctfst  ANIVFILE=Models\New3rdMeshJRMBetter_a.3d DATAFILE=Models\New3rdMeshJRMBetter_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=jrmgunOctfst  X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=jrmgunOctfst SEQ=All STARTFRAME=0 NUMFRAMES=53
#exec MESH SEQUENCE MESH=jrmgunOctfst SEQ=Select    STARTFRAME=0  NUMFRAMES=15 RATE=30 GROUP=Select
#exec MESH SEQUENCE MESH=jrmgunOctfst SEQ=Still     STARTFRAME=15 NUMFRAMES=1
#exec MESH SEQUENCE MESH=jrmgunOctfst SEQ=Down      STARTFRAME=16 NUMFRAMES=7  RATE=27
#exec MESH SEQUENCE MESH=jrmgunOctfst SEQ=Still2    STARTFRAME=52 NUMFRAMES=9
#exec MESH SEQUENCE MESH=jrmgunOctfst SEQ=Fire1     STARTFRAME=30 NUMFRAMES=10  RATE=22
#exec MESH SEQUENCE MESH=jrmgunOctfst SEQ=Fire2     STARTFRAME=40 NUMFRAMES=10  RATE=22

#exec MESHMAP NEW MESHMAP=jrmgunOctfst  MESH=jrmgunOctfst 
#exec MESHMAP SCALE MESHMAP=jrmgunOctfst  X=0.1 Y=0.1 Z=0.2

//************************* //
// **  Actual 3rd person mesh...

#exec MESH IMPORT MESH=jrmgunOctthd ANIVFILE=Models\NewBotMeshJRMBetter_a.3d DATAFILE=Models\NewBotMeshJRMBetter_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 

#exec MESH ORIGIN MESH=jrmgunOctthd  X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=jrmgunOctthd SEQ=All STARTFRAME=0 NUMFRAMES=53
#exec MESH SEQUENCE MESH=jrmgunOctthd SEQ=Select    STARTFRAME=0  NUMFRAMES=15 RATE=30 GROUP=Select
#exec MESH SEQUENCE MESH=jrmgunOctthd SEQ=Still     STARTFRAME=15 NUMFRAMES=1
#exec MESH SEQUENCE MESH=jrmgunOctthd SEQ=Down      STARTFRAME=16 NUMFRAMES=7  RATE=27
#exec MESH SEQUENCE MESH=jrmgunOctthd SEQ=Still2    STARTFRAME=52 NUMFRAMES=9
#exec MESH SEQUENCE MESH=jrmgunOctthd SEQ=Fire1     STARTFRAME=30 NUMFRAMES=10  RATE=22
#exec MESH SEQUENCE MESH=jrmgunOctthd SEQ=Fire2     STARTFRAME=40 NUMFRAMES=10  RATE=22

#exec MESHMAP NEW MESHMAP=jrmgunOctthd  MESH=jrmgunOctthd 
#exec MESHMAP SCALE MESHMAP=jrmgunOctthd  X=0.1 Y=0.1 Z=0.2



//***************************//

#exec TEXTURE IMPORT NAME=gnsknNew FILE=Textures\gnsknNew.bmp GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=NewGunJRM NUM=0 TEXTURE=gnsknNew


#exec TEXTURE IMPORT NAME=TMglss_0 FILE=Textures\glss_00.bmp GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=NewGunJRM NUM=3 TEXTURE=TMglss_0


#exec MESH IMPORT MESH=GunSepJRMTest ANIVFILE=Models\Sept_Gun_Anim_Redo_a.3d DATAFILE=Models\Sept_Gun_Anim_Redo_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=GunSepJRMTest X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=GunSepJRMTest SEQ=ALL    STARTFRAME=0 NUMFRAMES=101 RATE=24
#exec MESH SEQUENCE MESH=GunSepJRMTest SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=GunSepJRMTest MESH=GunSepJRMTest
#exec MESHMAP SCALE MESHMAP=GunSepJRMTest X=0.1 Y=0.1 Z=0.2


#exec MESH SEQUENCE MESH=GunSepJRMTest SEQ=All STARTFRAME=0 NUMFRAMES=53
#exec MESH SEQUENCE MESH=GunSepJRMTest SEQ=Select    STARTFRAME=0  NUMFRAMES=15 RATE=30 GROUP=Select
#exec MESH SEQUENCE MESH=GunSepJRMTest SEQ=Still     STARTFRAME=15 NUMFRAMES=1
#exec MESH SEQUENCE MESH=GunSepJRMTest SEQ=Down      STARTFRAME=16 NUMFRAMES=7  RATE=27
#exec MESH SEQUENCE MESH=GunSepJRMTest SEQ=Still2    STARTFRAME=52 NUMFRAMES=9
#exec MESH SEQUENCE MESH=GunSepJRMTest SEQ=Fire1     STARTFRAME=30 NUMFRAMES=10  RATE=22
#exec MESH SEQUENCE MESH=GunSepJRMTest SEQ=Fire2     STARTFRAME=40 NUMFRAMES=10  RATE=24




// :: Sound IMPORT ::

// :: FAILURE ::: 
#exec AUDIO IMPORT FILE="Sounds\BigSplosm.wav"          NAME="BigSplosm"  GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\TigShootFx.wav"         NAME="TigShootFx" GROUP="Arghg"

#exec AUDIO IMPORT FILE="Sounds\TeamFFHit.wav"          NAME="TeamFFHit" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigMedHit.wav"          NAME="tigMedHit" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigSmallHit.wav"        NAME="tigSmallHit" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigRicochet.wav"        NAME="tigRicochet" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigSelectSound.wav"     NAME="tigSelectSound" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigblipsloop.wav"       NAME="tigblipsloop" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigMinHit.wav"          NAME="tigMinHit" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigMinHitbloud.wav"     NAME="tigMinHitbloud" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigHardGrindHit.wav"    NAME="tigHardGrindHit" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigBleepsLonger.wav"    NAME="tigBleepsLonger" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigBassyThumpKick.wav"  NAME="tigBassyThumpKick" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigblipsloopAlt.wav"    NAME="tigblipsloopAlt" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigEnemySplat.wav"      NAME="tigEnemySplat" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigStubHit.wav"         NAME="tigStubHit" GROUP="Arghg"
#exec AUDIO IMPORT FILE="Sounds\tigHitFadeFade.wav"     NAME="tigHitFadeFade" GROUP="Arghg"




// True = perfect center screen, False = original UT99 AdjustAim
var config bool bPerfectAim;

var byte MyTeam ;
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
    // :: AAAA 
    /*
    BigSplodSound     = Sound(DynamicLoadObject("TeamInsta.Arghg.BigSplosm", class'Sound'));
    TigShootSound     = Sound(DynamicLoadObject("TeamInsta.Arghg.TigShootFx", class'Sound'));
    FriendlyFireSound = Sound(DynamicLoadObject("TeamInsta.Arghg.TeamFFHit", class'Sound'));
    tigMedHit         = Sound(DynamicLoadObject("TeamInsta.Arghg.tigMedHit", class'Sound'));
    tigSmallHit       = Sound(DynamicLoadObject("TeamInsta.Arghg.tigSmallHit", class'Sound'));
    tigRicochet       = Sound(DynamicLoadObject("TeamInsta.Arghg.tigRicochet", class'Sound'));
    SelectSound       = Sound(DynamicLoadObject("TeamInsta.Arghg.tigSelectSound", class'Sound'));

    */
}


simulated function BringUp()
{
    Super.BringUp();

    MyTeam=GetOwnerTeam();
    MultiSkins[0] = Texture'TeamInsta.Skins.GunSknOctMetal';
    MultiSkins[1] = WeaponSkins[MyTeam];
    MultiSkins[2] = WeaponSkins[MyTeam];
 

}

simulated function RenderOverlays(Canvas Canvas)
{

    MyTeam=GetOwnerTeam();
    MultiSkins[0] = Texture'TeamInsta.Skins.GunSknOctMetal';
    MultiSkins[1] = WeaponSkins[MyTeam];
    MultiSkins[2] = WeaponSkins[MyTeam];

    // :: Note for later, if 3rd person  change Skin [0]  for team, else change [2] 
    //MultiSkins[0]=Texture'TeamInsta.GunSixSkin1'
    //MultiSkins[1]=Texture'TeamInsta.GunSixSkin2'
    //MultiSkins[2]=Texture'TeamInsta.GunSixSkin3'

    Super.RenderOverlays(Canvas);
}


simulated function byte GetOwnerTeam()
{
    local Pawn P;

    P = Pawn(Owner);
    if (P != None && P.PlayerReplicationInfo != None)
    {
        // If it's a team game (CTF, TDM, DOM), use their actual team (0-3)
        if (Level.Game != None && Level.Game.bTeamGame)
        {
            if (P.PlayerReplicationInfo.Team <= 3)
                return P.PlayerReplicationInfo.Team;
        }
    }

    // Default/Fallback skin index for Deathmatch or non-team modes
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
    

    MyTeam=GetOwnerTeam();

    StartTrace = PawnOwner.Location + PawnOwner.Eyeheight * vect(0,0,1); 
    
    if ( bPerfectAim  && PawnOwner.IsA('PlayerPawn') )
    {
        X = vector(PawnOwner.ViewRotation);
    }
    else
    {
        // Bots, or humans with bPerfectAim set to false, use standard AdjustAim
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
    local Pawn Killer,Victim;

    local byte OtherTeam;
    local string MySurfFlags;
    local rotator RandomRot;
    local InstaZapBeam Beam;
    local Vector BeamDir;
    local float HitAngle;
    local float KillerLookZ ;
    local ZoneInfo KillerZone;

    local Vector ReflectVector;
    local rotator BaseRot, SpreadRot;
    local int i;
    local tigEffect WallFx ;


    // :: Gib Phuysics :: 
    local Carcass VictimCarcass;
    local Actor TargetGib;
    local Chunk G;
    local tigEffect MySplod; 

    local int j;
    local rotator RandRot;
    local Vector SplodPos;
    local tigAmbientBeam AmbBeam;
    local float BeamLen, Dist;

    Killer=Pawn(Owner);
    Victim=Pawn(Other);



    //StartTrace = Pawn(Owner).Location; //+ Pawn(Owner).EyeHeight * vect(0,0,1);

    StartTrace = Owner.Location + CalcDrawOffset() + (FireOffset.X + 20) * X + FireOffset.Y * Y + FireOffset.Z * Z;

    AimRotation = Pawn(Owner).ViewRotation;

    //SpawnBeam(StartTrace, HitLocation, AimRotation);


    HitAngle = X Dot HitNormal;
    
    
    // :: Low Gore Shadow Spawn
    if ( Victim !=None && Victim.PlayerReplicationInfo != None )
    
    {
      AirHitFX =Spawn(class'tigHitBoomSplod', Victim,, Victim.Location, Victim.Rotation);
      AirHitFX.SetTeam(MyTeam);
      ShadowMesh = Spawn(class'tigNoGoreKill', Victim,, Victim.Location, Victim.Rotation);   
      ShadowMeshPtl = Spawn(class'tigNoGoreKillParticle', Victim,, Victim.Location, Victim.Rotation);   
    }
    
    
    // ::  Self Immolate if in pain zone facing down ::
    
 
    if (Killer != None && Killer.Region.Zone != None)
    {
        KillerZone = Killer.Region.Zone;
        
        // 1. Check if zone is an active PainZone
        if (KillerZone != None && KillerZone.bPainZone && KillerZone.DamagePerSec > 0)
        {
            // 2. Check if player is aiming DOWN (-0.7 is roughly 45 degrees downward)
            KillerLookZ = Vector(Killer.ViewRotation).Z;

            if (KillerLookZ < -0.3)
            {
                // Spawn explosion effect at player
                MySplod = Spawn(class'TigSplodBlob', Killer,, Killer.Location, Killer.Rotation);
                MySplod.SetTeam(MyTeam);

                           // 2. Spawn 3-4 additional explosions on a 256uu radius circle
                    for (j = 0; j < 3 + Rand(2); j++) // 3 + 0 or 1 = 3 to 4 explosions
                    {
                        // Pick a completely random direction around the circle
                        RandRot.Yaw = Rand(65536);
                        RandRot.Pitch = 0;
                        RandRot.Roll = 0;

                        // Calculate position 256uu out using vector direction
                        SplodPos = Killer.Location + Vector(RandRot) * 256.0;
                        SplodPos.Z = Killer.Location.Z; // Lock to the same Z height

                        // Spawn outer explosion
                        MySplod=Spawn(class'TigSplodBlob', Killer,, SplodPos, Killer.Rotation);
                        MySplod.DrawScale =MySplod.DrawScale *4.5;
                        MySplod.SetTeam(MyTeam);
                    }


              
                Killer.SetPhysics(PHYS_Falling);
                Killer.Velocity =vect(0,0,1500);

                Killer.TakeDamage(4000, Killer,Killer.Location, vect(0,0,2000), 'RedeemerDeath');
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



    else if ( Other!=None && !Other.bIsPawn )

    {
    
    SplodBlobFx =Spawn(class'TigSplodBlob', Killer,, HitLocation, rotator(HitNormal));
    SplodBlobFx.SetTeam(MyTeam);
    SplodBlobFx.DrawScale=0.99;
                
        // Direct shot calculation using shot direction (X) and surface normal


        // Perpendicular / Head-On Impact (e.g. angle between -1.0 and -0.7)
        if (HitAngle < -0.99)
        {
            // Direct impact: Spawn Air Hit / Explosion effect, no ricochet beam
            AirHitFX=Spawn(Class'tigAirHit',,, HitLocation + HitNormal * 8, rotator(HitNormal));
            AirHitFX.SetTeam(MyTeam);
            AirHitFX.DrawScale=0.55;


        }
   // Glancing / Shallow Angle
        else
        {
            // 1. Calculate the base exact reflection direction (Ripper style)
            ReflectVector = X - 2.0 * (X Dot HitNormal) * HitNormal;
            BaseRot = rotator(ReflectVector);

            // 2. Spawn the main ricochet beam straight along the reflection path
            Beam = Spawn(class'InstaZapBeam', Killer,, HitLocation + HitNormal * 4, BaseRot);
            if (Beam != None)
            {
                Beam.Instigator = Killer;
                Beam.Velocity = Vector(BaseRot) * Beam.Speed;
                Beam.SetTeam(MyTeam);
                Beam.SetSpeedPCT(90+frand()*20);
            }

         
        


            // 3. Spawn 4 additional sub-beams scattered randomly around the reflection angle
            for (i = 0; i < 4; i++)
            {
                // Add a random cone spread (e.g. up to ~15 degrees offset in Pitch/Yaw)
                SpreadRot = BaseRot;
                SpreadRot.Pitch += (FRand() * 5460) - 2730; 
                SpreadRot.Yaw   += (FRand() * 5460) - 2730;
                SpreadRot.Roll  += Rand(65535);

                // Spawn scattered effect beam
                Beam = Spawn(class'InstaZapBeam', Killer,, HitLocation + HitNormal * 4, SpreadRot);
                if (Beam != None)
                {
                    Beam.Instigator = Killer;
                    //Beam.Velocity = Vector(SpreadRot) * (Beam.Speed * (0.6 + FRand() * 0.4)); // Optional speed variation
                    Beam.SetTeam(MyTeam);
                    Beam.SetSpeedPCT(80.0000 + FRand()*40.0000);
                }
            }
        }

   
    }


    // ::: FX BEAM LLL 
    SpawnEffect(HitLocation, Owner.Location + CalcDrawOffset() + (FireOffset.X + 20) * X + FireOffset.Y * Y + FireOffset.Z * Z);

    // Check other is not on same team , then spawn explosion ring
    if( Victim != None )
    {
        //:: tigFXring 
        MyRingFx=Spawn(class'tigFXring',,, HitLocation+HitNormal*2,rotator(HitNormal));
        MyRingFx.SetTeam(MyTeam);

    }



    // ARGH! I shot my team mate! WTF?!?!
    if (Level.Game != None && Level.Game.bTeamGame)
    {
        if (Killer != None && Victim != None && Killer.PlayerReplicationInfo != None && Victim.PlayerReplicationInfo != None)
        {
            
            OtherTeam = Victim.PlayerReplicationInfo.Team;

            // Same team hit detected!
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

    // Air Hit!!
    if( Victim != None && Victim.Physics == PHYS_Falling  )
    {

            AirHitFX=Spawn(Class'tigAirHit',,, HitLocation + HitNormal * 8, rotator(HitNormal));
            AirHitFX.SetTeam(MyTeam);

            
            
        //Spawn(AirHitClass[MyTeam],,, HitLocation+HitNormal*8,Other.Rotation);

        //omg mayhem!  an extra carcass!!
        Victim.SpawnGibbedCarcass();

       Victim.PlaySound(tigMedHit, SLOT_None, 1.0);
    }

    // :: Spawn Wall Glow ::
    if( !Other.bIsPawn )
        {
 
             AirHitFX =   Spawn(Class'tigSplatSmall',,, HitLocation   , rotator(HitNormal));
             AirHitFX.SetTeam(MyTeam);

             WallFx =   Spawn(Class'TeamInsta.tigHitWall',,, HitLocation+HitNormal*0.125, rotator(HitNormal));
             WallFx.SetTeam(MyTeam);


        }


    if( Other != self && Other != Owner && Other != None )
    {
   
        Other.TakeDamage(HitDamage, Pawn(Owner), HitLocation, 60000.0*X, MyDamageType);
    }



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
     
}



function SpawnEffect(vector HitLocation, vector SmokeLocation)
{
    local tigShockBeam Smoke;
    local Vector DVector, SpawnLoc;
    local int NumPoints;
    local rotator SmokeRotation;
    local float TargetDistance, RequiredScale;
    local tigBeamLong LongBeam;

    MyTeam=GetOwnerTeam();

    DVector = HitLocation - SmokeLocation;
    TargetDistance = VSize(DVector);

    if (TargetDistance < 1.0)
        return;

    SmokeRotation = rotator(DVector);

    // --- 1. Spawn Standard Shock Beam Effects ---
    NumPoints = TargetDistance / 135.0;
    if (NumPoints >= 1)
    {
        SmokeRotation.Roll = Rand(65535);
        Smoke = Spawn(class'tigShockBeam',,, SmokeLocation, SmokeRotation);
        Smoke.SetTeam(MyTeam) ;
        if (Smoke != None)
        {
            Smoke.MoveAmount = DVector / NumPoints;
            Smoke.NumPuffs = NumPoints - 1;
        }
    }

    // --- 2. Spawn tigBeamLong (Shifted Forward to Center) ---
    // Scale relative to 256 units @ 1.26 DrawScale
    RequiredScale = (TargetDistance / 256.0) * 1.26;

    // Offset spawn origin forward to the exact midpoint between Muzzle and HitLocation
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
    //MultiSkins[0]=Texture'TeamInsta.Skins.gnskn2';
    //MultiSkins[1]=Texture'TeamInsta.Skins.gnskn1';
    Mesh=PickupViewMesh ;// LodMesh'TeamInsta.jrmtigpm';
}

    
 

defaultproperties
{
      WeaponSkins(0)=Texture'TeamInsta.Skins.octgun_glass_n00'
      WeaponSkins(1)=Texture'TeamInsta.Skins.octgun_glass_n01'
      WeaponSkins(2)=Texture'TeamInsta.Skins.octgun_glass_n02'
      WeaponSkins(3)=Texture'TeamInsta.Skins.octgun_glass_n03'
      WeaponSkins(4)=Texture'TeamInsta.Skins.octgun_glass_n04'
     MultiSkins(0) = Texture'TeamInsta.Skins.GunSknOctMetal'
     MultiSkins(1) = Texture'TeamInsta.Skins.octgun_glass_n04'
     MultiSkins(2) = Texture'TeamInsta.Skins.octgun_glass_n04'
     

     MyTeam=4
      Mesh=LodMesh'TeamInsta.TIGnPlayerNew';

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
      tigMedHit         =Sound'TeamInsta.Arghg.tigMedHit' 
      tigSmallHit       =Sound'TeamInsta.Arghg.tigSmallHit' 
      tigRicochet       =Sound'TeamInsta.Arghg.tigRicochet' 
}

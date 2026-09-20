//=============================================================================
// InstaZapBeam.
//=============================================================================
class InstaZapBeam expands Projectile;

#exec MESH IMPORT MESH=ZapBeam ANIVFILE=Models\InstaZapBeam_a.3d DATAFILE=Models\InstaZapBeam_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=ZapBeam X=0 Y=0 Z=0 YAW=64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=ZapBeam SEQ=ALL           STARTFRAME=0 NUMFRAMES=17 RATE=24
#exec MESH SEQUENCE MESH=ZapBeam SEQ=Still         STARTFRAME=0 NUMFRAMES=1 RATE=24
#exec MESH SEQUENCE MESH=ZapBeam SEQ=Shoot         STARTFRAME=0 NUMFRAMES=8 RATE=24
#exec MESH SEQUENCE MESH=ZapBeam SEQ=Looping       STARTFRAME=8 NUMFRAMES=8 RATE=24


#exec MESHMAP NEW MESHMAP=ZapBeam MESH=ZapBeam
#exec MESHMAP SCALE MESHMAP=ZapBeam X=0.1 Y=0.1 Z=0.2



#exec MESH IMPORT MESH=RicoChett ANIVFILE=Models\RicochetNew_a.3d DATAFILE=Models\RicochetNew_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=RicoChett X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=RicoChett SEQ=ALL           STARTFRAME=0 NUMFRAMES=17 RATE=12
#exec MESH SEQUENCE MESH=RicoChett SEQ=Still         STARTFRAME=0 NUMFRAMES=1 RATE=48
#exec MESH SEQUENCE MESH=RicoChett SEQ=Shoot         STARTFRAME=0 NUMFRAMES=8 RATE=48
#exec MESH SEQUENCE MESH=RicoChett SEQ=Looping       STARTFRAME=8 NUMFRAMES=8 RATE=48

#exec MESHMAP NEW MESHMAP=RicoChett MESH=RicoChett
#exec MESHMAP SCALE MESHMAP=RicoChett X=0.1 Y=0.1 Z=0.2


var float InitialLifeSpan;
var float MaxDrawScale;
var tigEffect MyImpactFX;

 var byte MyTeam ;            // :: Team Number reference ::
 var texture TeamSkins[5] ; // :: TeamSkins Placeholders :: 
 var sound tigEffectSound;    // :: Generic Instant Effect Sound ( Play at Source )  :: 
 var int MultiSkinSlot;   // :: Flag for Multiskin textures to flip or not.

function SetTeam(byte NewTeam)
{

    

    if ( NewTeam >=0  &&  NewTeam  <4  )        
    {
    MyTeam = NewTeam;
    }
    else
    {
    MyTeam=4;
    }

    Texture= TeamSkins[MyTeam];
    Skin= TeamSkins[MyTeam];
    MultiSkins[MultiSkinSlot]= TeamSkins[MyTeam];

}

 function SetSpeedPCT (float  MySpeedPCT )
 
 {
     local float Multiplier;
    Multiplier = MySpeedPCT  / 100.0000;
    Velocity = Normal (Velocity) *  MaxSpeed * Multiplier;
    SoundPitch = 64 +  (16.000 * MySpeedPCT  / 100.000 );
 }


simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    
    // Set initial movement if spawned as a projectile
    Velocity = (Speed  +  (Frand() * 400 )  ) * Vector(Rotation);
    PlayAnim('Shoot', 0.6);
    // Set team texture based on Instigator or Owner
}



simulated function Tick(float DeltaTime)
{
    // Smoothly scale scale/translucency over the 2-second lifespan
    if (LifeSpan > 0.0)
    {
        ScaleGlow = LifeSpan / InitialLifeSpan;
    }

        
}

simulated function AnimEnd()
{
    // Check if the animation that just finished was 'Shoot'
    if (AnimSequence == 'Shoot')
    {
        LoopAnim('Looping', 0.2);
    }
}

simulated function HitWall(vector HitNormal, actor Wall)
{
   // MyImpactFX= Spawn(Class'Axes_Blender_UT',,, Location , rotator(HitNormal));



//    MyImpactFX= Spawn(Class'tigSmallRicoHit',,, Location , rotator(HitNormal));



     MyImpactFX= Spawn(Class'tigSmallRicoHit',,, Location , Rotation);


    // :: Spawn FX
    //MyImpactFX= Spawn(Class'Axes_Blender_UT_Small',,, Location, rotator(HitNormal));
    
    if (MyImpactFX != None) 
    { 
        MyImpactFX.SetTeam (MyTeam) ;
        //MyImpactFX.DrawScale=20;
    }


    
    Destroy();
}

defaultproperties
{

    Physics=PHYS_Projectile
    bFixedRotationDir=True
    RotationRate=(Roll=54000) // Spins smoothly at exactly the same speed for all players
    MyTeam=4
    MultiSkinSlot=0
    DrawType=DT_Mesh
    Mesh=RicoChett
    Style=STY_Translucent
    bUnlit=True
    Skin=Texture'TeamInsta.Skins.tringsk4'  
    TeamSkins(0)=Texture'TeamInsta.Skins.tringsk0'
    TeamSkins(1)=Texture'TeamInsta.Skins.tringsk1'
    TeamSkins(2)=Texture'TeamInsta.Skins.tringsk2'
    TeamSkins(3)=Texture'TeamInsta.Skins.tringsk3'
    TeamSkins(4)=Texture'TeamInsta.Skins.tringsk4'  
    Speed=2400.000000
    MaxSpeed=2400.000000
    DrawScale=2
    LifeSpan=2.000000
    InitialLifeSpan=1.000000
    ScaleGlow=1.000000
    bNetTemporary=True
    bGameRelevant=False
    RemoteRole=ROLE_SimulatedProxy
    AmbientSound=Sound'TeamInsta.Arghg.tigblipsloop'
    SoundRadius=48
    SoundVolume=180
    SoundPitch=64


}





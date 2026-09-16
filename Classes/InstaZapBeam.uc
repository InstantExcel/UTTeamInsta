//=============================================================================
// InstaZapBeam.
//=============================================================================
class InstaZapBeam expands Projectile;

#exec MESH IMPORT MESH=ZapBeam ANIVFILE=Models\InstaZapBeam_a.3d DATAFILE=Models\InstaZapBeam_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=ZapBeam X=0 Y=0 Z=0 YAW=64 PITCH=0 ROLL=0


#exec MESH SEQUENCE MESH=ZapBeam SEQ=Still         STARTFRAME=0 NUMFRAMES=1 RATE=24
#exec MESH SEQUENCE MESH=ZapBeam SEQ=Shoot         STARTFRAME=0 NUMFRAMES=25 RATE=24
#exec MESH SEQUENCE MESH=ZapBeam SEQ=Looping       STARTFRAME=26 NUMFRAMES=13 RATE=24


#exec MESHMAP NEW MESHMAP=ZapBeam MESH=ZapBeam
#exec MESHMAP SCALE MESHMAP=ZapBeam X=0.1 Y=0.1 Z=0.2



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

    // :: Spawn FX
    MyImpactFX= Spawn(Class'tigSmallImpact',,, Location + HitNormal * 2, rotator(HitNormal));
    if (MyImpactFX != None) 
    { 
        MyImpactFX.SetTeam (MyTeam) ;
        MyImpactFX.DrawScale=60;
    }

    // :: Spawn FX
    MyImpactFX= Spawn(Class'tigMedImpact',,, Location + HitNormal * 4, rotator(HitNormal));
    if (MyImpactFX != None) 
    { 
        MyImpactFX.SetTeam (MyTeam) ;
        
    }
    
    Destroy();
}

defaultproperties
{
    MyTeam=4
    MultiSkinSlot=0
    DrawType=DT_Mesh
    Mesh=ZapBeam
    Style=STY_Translucent
    bUnlit=True
    Skin=Texture'TeamInsta.Skins.glbskn_4'
    TeamSkins(0)=Texture'TeamInsta.Skins.gnskn2t_0'
    TeamSkins(1)=Texture'TeamInsta.Skins.gnskn2t_1'
    TeamSkins(2)=Texture'TeamInsta.Skins.gnskn2t_2'
    TeamSkins(3)=Texture'TeamInsta.Skins.gnskn2t_3'
    TeamSkins(4)=Texture'TeamInsta.Skins.gnskn2' 
    Speed=2400.000000
    MaxSpeed=2400.000000
    DrawScale=3
    LifeSpan=2.000000
    InitialLifeSpan=1.000000
    ScaleGlow=1.000000
    bNetTemporary=True
    bGameRelevant=False
    RemoteRole=ROLE_SimulatedProxy
    AmbientSound=Sound'TeamInsta.Arghg.tigblipsloop'
    SoundRadius=48
    SoundVolume=180

}





//=============================================================================
// LongBeam.
//=============================================================================
class tigBeamLong expands tigShockBeam;

#exec MESH IMPORT MESH=TigBeamLong ANIVFILE=Models\LongBeam_a.3d DATAFILE=Models\LongBeam_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
//#exec MESH ORIGIN MESH=TigBeamLong X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0
#exec MESH ORIGIN MESH=TigBeamLong X=0 Y=0 Z=0 YAW=16320 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=TigBeamLong SEQ=ALL    STARTFRAME=0 NUMFRAMES=40 RATE=24
#exec MESH SEQUENCE MESH=TigBeamLong SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=TigBeamLong MESH=Cube
#exec MESHMAP SCALE MESHMAP=TigBeamLong X=0.1 Y=0.1 Z=0.2


#exec TEXTURE IMPORT NAME=beambolt_00 FILE=Textures\beambolt00.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=beambolt_01 FILE=Textures\beambolt01.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=beambolt_02 FILE=Textures\beambolt02.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=beambolt_03 FILE=Textures\beambolt03.pcx GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=beambolt_04 FILE=Textures\beam_iv.bmp GROUP=Skins FLAGS=2


#exec MESHMAP SETTEXTURE MESHMAP=TigBeamLong NUM=0 TEXTURE=beambolt00 FLAGS=2



/*
var float FadeTime;




simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    ScaleGlow = 1.0;
    FadeTime = 0.25;
}

simulated function Tick(float DeltaTime)
{

        local Rotator NewRot;


    Super.Tick(DeltaTime);

    // Smoothly fade out ScaleGlow over 0.25s
    ScaleGlow -= (DeltaTime / FadeTime);
    
    if (ScaleGlow <= 0.0)
    {
        Destroy();
    }


    // 2. Continuous Pitch spin (90 degrees / 16384 uu per second)
    NewRot = Rotation;
    NewRot.Roll +=   (900.0 +  (  Frand() *500) )  * DeltaTime;
    SetRotation(NewRot);
}

*/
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
    MultiSkins[0]= TeamSkins[MyTeam];

}


defaultproperties
{

    MoveAmount=(X=0.000000,Y=0.000000,Z=0.000000)
    NumPuffs=0
    DrawType=DT_Mesh
    Mesh=Mesh'TigBeamLong'
    DrawScale=12.6  // This equates to 2560 in length on the Y axis.
    Style=STY_Translucent
    bUnlit=True
    bNetTemporary=True
    RemoteRole=ROLE_SimulatedProxy
    MyTeam=0;
    Skin=Texture'TeamInsta.Skins.beambolt_00'
    MultiSkins(0)=Texture'TeamInsta.Skins.beambolt_00'
    TeamSkins(0)=Texture'TeamInsta.Skins.beambolt_00'
    TeamSkins(1)=Texture'TeamInsta.Skins.beambolt_01'
    TeamSkins(2)=Texture'TeamInsta.Skins.beambolt_02'
    TeamSkins(3)=Texture'TeamInsta.Skins.beambolt_03'
    TeamSkins(4)=Texture'TeamInsta.Skins.beambolt_04'
    bParticles=False
    Physics=PHYS_Rotating
    bFixedRotationDir=True
    RotationRate=(Roll=1000000)
    DesiredRotation=(Roll=20000)
}
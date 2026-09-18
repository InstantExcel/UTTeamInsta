//=============================================================================
// SmallHit.
//=============================================================================
class tigSmallImpact expands tigEffect;

#exec MESH IMPORT MESH=fxSmallImpactAnim ANIVFILE=Models\SmallHit_a.3d DATAFILE=Models\SmallHit_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=fxSmallImpactAnim X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0


#exec MESH SEQUENCE MESH=fxSmallImpactAnim SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24
#exec MESH SEQUENCE MESH=fxSmallImpactAnim SEQ=Splat    STARTFRAME=0 NUMFRAMES=12 RATE=24


#exec MESHMAP NEW MESHMAP=fxSmallImpactAnim MESH=fxSmallImpactAnim
#exec MESHMAP SCALE MESHMAP=fxSmallImpactAnim X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=glbskn_0.bmp FILE=Textures\glbskn_0.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=fxSmallImpactAnim NUM=0 TEXTURE=glbskn_0.bmp



simulated function PostBeginPlay()
{
    local rotator FixedRot;
    local float DrawScaleMult ;


    //DrawScaleMult =1 + Frand() * 4;

    //DrawScale = 25 + ( DrawScaleMult * 25) ;
    
    Super.PostBeginPlay();
    
    // 1. Start the hit animation
    PlayAnim('Splat', 1.0);
    
    // 2. Pitch the mesh 90 degrees so the Z-up top faces the HitNormal
    /*
    FixedRot = Rotation;
    FixedRot.Roll += 16384; 
    FixedRot.Pitch += 16384; 
    SetRotation(FixedRot);
    */
}

simulated function AnimEnd()
{
    Destroy();
}

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=fxSmallImpactAnim
    Style=STY_Translucent
    bUnlit=True
    DrawScale=75
    TeamSkins(0)=Texture'TeamInsta.Skins.glbskn_0'
    TeamSkins(1)=Texture'TeamInsta.Skins.glbskn_1'
    TeamSkins(2)=Texture'TeamInsta.Skins.glbskn_2'
    TeamSkins(3)=Texture'TeamInsta.Skins.glbskn_3'
    TeamSkins(4)=Texture'TeamInsta.Skins.glbskn_4' 

}
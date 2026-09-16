//=============================================================================
// WallInstaSplat.
//=============================================================================
class tigMedImpact expands tigEffect;

#exec MESH IMPORT MESH=WallHitRound ANIVFILE=Models\WallInstaSplat_a.3d DATAFILE=Models\WallInstaSplat_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=WallHitRound X=0 Y=0 Z=0 YAW=64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=WallHitRound SEQ=Splat    STARTFRAME=0 NUMFRAMES=12 RATE=24
#exec MESH SEQUENCE MESH=WallHitRound SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=WallHitRound MESH=WallHitRound
#exec MESHMAP SCALE MESHMAP=WallHitRound X=0.1 Y=0.1 Z=0.2


simulated function PostBeginPlay()
{   
    Super.PostBeginPlay();
    PlayAnim('Splat', 1.0);

}


simulated function AnimEnd()
{
    Destroy();
}
defaultproperties
{

    Style=STY_Translucent
    bUnlit=True
    DrawType=DT_Mesh
    Mesh=WallHitRound
    DrawScale=2;
    TeamSkins(0)=Texture'TeamInsta.Skins.glbskn_0'
    TeamSkins(1)=Texture'TeamInsta.Skins.glbskn_1'
    TeamSkins(2)=Texture'TeamInsta.Skins.glbskn_2'
    TeamSkins(3)=Texture'TeamInsta.Skins.glbskn_3'
    TeamSkins(4)=Texture'TeamInsta.Skins.glbskn_4' 

}
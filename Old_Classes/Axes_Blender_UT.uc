//=============================================================================
// Axes_Blender_UT.
//=============================================================================
class Axes_Blender_UT expands tigEffect;

#exec MESH IMPORT MESH=AxisBlend ANIVFILE=Models\Axes_Blender_UT_a.3d DATAFILE=Models\Axes_Blender_UT_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=AxisBlend X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=AxisBlend SEQ=ALL    STARTFRAME=0 NUMFRAMES=250 RATE=24
#exec MESH SEQUENCE MESH=AxisBlend SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=AxisBlend MESH=AxisBlend
#exec MESHMAP SCALE MESHMAP=AxisBlend X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=LoSpec500 FILE=Textures\LoSpec500.pcx GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=AxisBlend NUM=0 TEXTURE=LoSpec500


function AutoSetTeam()
{
// :: Don't auto-set team :: 
}
function SetTeam(byte NewTeam)
{
//:: Do nothing ::
}


defaultproperties
{
    LifeSpan=4;
    DrawType=DT_Mesh
    Mesh=AxisBlend
    Style=STY_Normal
    bUnlit=True
    ScaleGlow=20
    Texture=Texture'TeamInsta.Skins.LoSpec500'
    Skin=Texture'TeamInsta.Skins.LoSpec500'
    MultiSkins(0)=Texture'TeamInsta.Skins.LoSpec500'
}







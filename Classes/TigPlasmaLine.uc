//=============================================================================
// TigPlasmaLine.
//=============================================================================
class TigPlasmaLine expands tigEffect;

#exec MESH IMPORT MESH=tigPlasmaLine ANIVFILE=Models\TigPlasmaLine_a.3d DATAFILE=Models\TigPlasmaLine_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=tigPlasmaLine X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=tigPlasmaLine SEQ=ALL    STARTFRAME=0 NUMFRAMES=20 RATE=24
#exec MESH SEQUENCE MESH=tigPlasmaLine SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=tigPlasmaLine MESH=tigPlasmaLine
#exec MESHMAP SCALE MESHMAP=tigPlasmaLine X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=glbskn_0.bmp FILE=Textures\glbskn_0.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=tigPlasmaLine NUM=0 TEXTURE=glbskn_0.bmp

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=tigPlasmaLine

    ScaleGlow=1.200000
    TeamSkins(0)=Texture'TeamInsta.Skins.glbskn_0'
    TeamSkins(1)=Texture'TeamInsta.Skins.glbskn_1'
    TeamSkins(2)=Texture'TeamInsta.Skins.glbskn_2'
    TeamSkins(3)=Texture'TeamInsta.Skins.glbskn_3'
    TeamSkins(4)=Texture'TeamInsta.Skins.glbskn_4'

}
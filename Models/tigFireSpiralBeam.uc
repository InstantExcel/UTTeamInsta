//=============================================================================
// tigFireSpiralBeam.
//=============================================================================
class tigFireSpiralBeam expands actor;

#exec MESH IMPORT MESH=fire_spiral ANIVFILE=Models\tigFireSpiralBeam_a.3d DATAFILE=Models\tigFireSpiralBeam_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=fire_spiral X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=fire_spiral SEQ=ALL    STARTFRAME=0 NUMFRAMES=20 RATE=24
#exec MESH SEQUENCE MESH=fire_spiral SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=fire_spiral MESH=fire_spiral
#exec MESHMAP SCALE MESHMAP=fire_spiral X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=glbskn_0.bmp FILE=Textures\glbskn_0.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=fire_spiral NUM=0 TEXTURE=glbskn_0.bmp

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=fire_spiral
}
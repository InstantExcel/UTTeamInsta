//=============================================================================
// tigSmallBeamSpin.
//=============================================================================
class tigSmallBeamSpin expands actor;

#exec MESH IMPORT MESH=Cube ANIVFILE=Models\tigSmallBeamSpin_a.3d DATAFILE=Models\tigSmallBeamSpin_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=Cube X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=Cube SEQ=ALL    STARTFRAME=0 NUMFRAMES=20 RATE=24
#exec MESH SEQUENCE MESH=Cube SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=Cube MESH=Cube
#exec MESHMAP SCALE MESHMAP=Cube X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=glbskn_0.bmp FILE=Textures\glbskn_0.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=Cube NUM=0 TEXTURE=glbskn_0.bmp

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=Cube
}
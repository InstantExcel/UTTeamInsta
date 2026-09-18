//=============================================================================
// tigSplatSmall.
//=============================================================================
class tigSplatSmall expands actor;

#exec MESH IMPORT MESH=Splaaattt  ANIVFILE=Models\tigSplatSmall_a.3d DATAFILE=Models\tigSplatSmall_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=Splaaattt  X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=Splaaattt  SEQ=ALL    STARTFRAME=0 NUMFRAMES=10 RATE=24
#exec MESH SEQUENCE MESH=Splaaattt  SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=Splaaattt  MESH=Splaaattt 
#exec MESHMAP SCALE MESHMAP=Splaaattt  X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=tringsk0.bmp FILE=Textures\tringsk0.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=Splaaattt  NUM=0 TEXTURE=tringsk0.bmp

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=Splaaattt 
}
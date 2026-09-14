//=============================================================================
// GUN_V_four_d.
//=============================================================================
class GUN_V_four_d expands actor;

#exec MESH IMPORT MESH=FAIL_V4 ANIVFILE=Models\GUN_V_four_d_a.3d DATAFILE=Models\GUN_V_four_d_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=FAIL_V4 X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=FAIL_V4 SEQ=ALL    STARTFRAME=0 NUMFRAMES=52 RATE=24
#exec MESH SEQUENCE MESH=FAIL_V4 SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=FAIL_V4 MESH=FAIL_V4
#exec MESHMAP SCALE MESHMAP=FAIL_V4 X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=Gunv4 FILE=Textures\Gunv4.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=FAIL_V4 NUM=0 TEXTURE=Gunv4

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=FAIL_V4
}
//=============================================================================
// LongBeam.
//=============================================================================
class LongBeam expands actor;

#exec MESH IMPORT MESH=0_TRANSLUCENT/_LU ANIVFILE=Models\LongBeam_a.3d DATAFILE=Models\LongBeam_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=0_TRANSLUCENT/_LU X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=0_TRANSLUCENT/_LU SEQ=ALL    STARTFRAME=0 NUMFRAMES=40 RATE=24
#exec MESH SEQUENCE MESH=0_TRANSLUCENT/_LU SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=0_TRANSLUCENT/_LU MESH=0_TRANSLUCENT/_LU
#exec MESHMAP SCALE MESHMAP=0_TRANSLUCENT/_LU X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=beam_iv.bmp FILE=Textures\beam_iv.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=0_TRANSLUCENT/_LU NUM=0 TEXTURE=beam_iv.bmp

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=0_TRANSLUCENT/_LU
}
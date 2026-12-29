//=============================================================================
// tigbulkbeamspinInner.
//=============================================================================
class tigbulkbeamspinInner expands actor;

#exec MESH IMPORT MESH=SpiralSmaller ANIVFILE=Models\tigbulkbeamspinInner_a.3d DATAFILE=Models\tigbulkbeamspinInner_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=SpiralSmaller X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=SpiralSmaller SEQ=ALL    STARTFRAME=0 NUMFRAMES=20 RATE=24
#exec MESH SEQUENCE MESH=SpiralSmaller SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=SpiralSmaller MESH=SpiralSmaller
#exec MESHMAP SCALE MESHMAP=SpiralSmaller X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=glbskn_0.bmp FILE=Textures\glbskn_0.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=SpiralSmaller NUM=0 TEXTURE=glbskn_0.bmp

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=SpiralSmaller
}
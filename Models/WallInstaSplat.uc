//=============================================================================
// WallInstaSplat.
//=============================================================================
class WallInstaSplat expands actor;

#exec MESH IMPORT MESH=WallHitRound ANIVFILE=Models\WallInstaSplat_a.3d DATAFILE=Models\WallInstaSplat_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=WallHitRound X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=WallHitRound SEQ=ALL    STARTFRAME=0 NUMFRAMES=12 RATE=24
#exec MESH SEQUENCE MESH=WallHitRound SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=WallHitRound MESH=WallHitRound
#exec MESHMAP SCALE MESHMAP=WallHitRound X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=beam_iv.bmp FILE=Textures\beam_iv.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=WallHitRound NUM=0 TEXTURE=beam_iv.bmp

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=WallHitRound
}
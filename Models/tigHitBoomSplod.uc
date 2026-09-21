//=============================================================================
// tigHitBoomSplod.
//=============================================================================
class tigHitBoomSplod expands actor;

#exec MESH IMPORT MESH=BoomSplodHi ANIVFILE=Models\tigHitBoomSplod_a.3d DATAFILE=Models\tigHitBoomSplod_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=BoomSplodHi X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=BoomSplodHi SEQ=ALL    STARTFRAME=0 NUMFRAMES=17 RATE=24
#exec MESH SEQUENCE MESH=BoomSplodHi SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=BoomSplodHi MESH=BoomSplodHi
#exec MESHMAP SCALE MESHMAP=BoomSplodHi X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=tringsk0.bmp FILE=Textures\tringsk0.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=BoomSplodHi NUM=0 TEXTURE=tringsk0.bmp

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=BoomSplodHi
}
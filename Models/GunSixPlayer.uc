//=============================================================================
// GunSixPlayer.
//=============================================================================
class GunSixPlayer expands actor;

#exec MESH IMPORT MESH=GunBig ANIVFILE=Models\GunSixPlayer_a.3d DATAFILE=Models\GunSixPlayer_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=GunBig X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=GunBig SEQ=ALL    STARTFRAME=0 NUMFRAMES=101 RATE=24
#exec MESH SEQUENCE MESH=GunBig SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=GunBig MESH=GunBig
#exec MESHMAP SCALE MESHMAP=GunBig X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=gun_skin_01_big.png FILE=Textures\gun_skin_01_big.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=GunBig NUM=0 TEXTURE=gun_skin_01_big.png

#exec TEXTURE IMPORT NAME=gun_skin_02_big.png FILE=Textures\gun_skin_02_big.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=GunBig NUM=1 TEXTURE=gun_skin_02_big.png

#exec TEXTURE IMPORT NAME=gun_skin_03.png FILE=Textures\gun_skin_03.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=GunBig NUM=2 TEXTURE=gun_skin_03.png

#exec TEXTURE IMPORT NAME=gun_skin_03.png FILE=Textures\gun_skin_03.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=GunBig NUM=3 TEXTURE=gun_skin_03.png

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=GunBig
}
//=============================================================================
// tigTestGun.
//=============================================================================
class tigTestGun expands Decoration;

#exec MESH IMPORT MESH=TempGunTig ANIVFILE=Models\tigTestGun_a.3d DATAFILE=Models\tigTestGun_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=TempGunTig X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=TempGunTig SEQ=ALL    STARTFRAME=0 NUMFRAMES=52 RATE=24
#exec MESH SEQUENCE MESH=TempGunTig SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=TempGunTig MESH=TempGunTig
#exec MESHMAP SCALE MESHMAP=TempGunTig X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=gnskn1.png FILE=Textures\gnskn1.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=TempGunTig NUM=0 TEXTURE=gnskn1.png

#exec TEXTURE IMPORT NAME=gnskn1.png FILE=Textures\gnskn1.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=TempGunTig NUM=1 TEXTURE=gnskn1.png

#exec TEXTURE IMPORT NAME=gnskn1.png FILE=Textures\gnskn1.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=TempGunTig NUM=2 TEXTURE=gnskn1.png

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=TempGunTig
}
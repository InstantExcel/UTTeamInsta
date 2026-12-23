//=============================================================================
// GunSixPlayerDecNew.
//=============================================================================
class GunSixPlayerDecNew expands actor;

#exec MESH IMPORT MESH=TIGnPlayerNewDec ANIVFILE=Models\GunSixPlayerDecNew_a.3d DATAFILE=Models\GunSixPlayerDecNew_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=TIGnPlayerNewDec X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=TIGnPlayerNewDec SEQ=ALL    STARTFRAME=0 NUMFRAMES=102 RATE=24
#exec MESH SEQUENCE MESH=TIGnPlayerNewDec SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=TIGnPlayerNewDec MESH=TIGnPlayerNewDec
#exec MESHMAP SCALE MESHMAP=TIGnPlayerNewDec X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=Texture FILE=Textures\Texture.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=TIGnPlayerNewDec NUM=0 TEXTURE=Texture

#exec TEXTURE IMPORT NAME=Texture FILE=Textures\Texture.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=TIGnPlayerNewDec NUM=1 TEXTURE=Texture

#exec TEXTURE IMPORT NAME=Texture FILE=Textures\Texture.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=TIGnPlayerNewDec NUM=2 TEXTURE=Texture

#exec TEXTURE IMPORT NAME=gun_skin_02_big.png FILE=Textures\gun_skin_02_big.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=TIGnPlayerNewDec NUM=3 TEXTURE=gun_skin_02_big.png

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=TIGnPlayerNewDec
}
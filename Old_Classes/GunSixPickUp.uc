//=============================================================================
// GunSixPickUp.
//=============================================================================
class GunSixPickUp expands Decoration;

#exec MESH IMPORT MESH=TIGnPickUpNew ANIVFILE=Models\GunSixPickUp_a.3d DATAFILE=Models\GunSixPickUp_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=TIGnPickUpNew X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=TIGnPickUpNew SEQ=ALL    STARTFRAME=0 NUMFRAMES=110 RATE=24
#exec MESH SEQUENCE MESH=TIGnPickUpNew SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=TIGnPickUpNew MESH=TIGnPickUpNew
#exec MESHMAP SCALE MESHMAP=TIGnPickUpNew X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=GunSixPickUp FILE=Textures\GunSixPickUp.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=TIGnPickUpNew NUM=0 TEXTURE=GunSixPickUp

#exec TEXTURE IMPORT NAME=GunSixPickUp FILE=Textures\GunSixPickUp.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=TIGnPickUpNew NUM=0 TEXTURE=GunSixPickUp


#exec MESH IMPORT MESH=TempGunTig ANIVFILE=Models\tigTestGun_a.3d DATAFILE=Models\tigTestGun_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=TempGunTig X=0 Y=0 Z=0 YAW=64 PITCH=0 ROLL=0

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=TIGnPickUpNew
}
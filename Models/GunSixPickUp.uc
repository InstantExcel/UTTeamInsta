//=============================================================================
// GunSixPickUp.
//=============================================================================
class GunSixPickUp expands actor;

#exec MESH IMPORT MESH=GunPickup ANIVFILE=Models\GunSixPickUp_a.3d DATAFILE=Models\GunSixPickUp_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=GunPickup X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=GunPickup SEQ=ALL    STARTFRAME=0 NUMFRAMES=110 RATE=24
#exec MESH SEQUENCE MESH=GunPickup SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=GunPickup MESH=GunPickup
#exec MESHMAP SCALE MESHMAP=GunPickup X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=GunSixPickUp.bmp FILE=Textures\GunSixPickUp.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=GunPickup NUM=0 TEXTURE=GunSixPickUp.bmp

#exec TEXTURE IMPORT NAME=GunSixPickUp.bmp FILE=Textures\GunSixPickUp.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=GunPickup NUM=1 TEXTURE=GunSixPickUp.bmp

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=GunPickup
}
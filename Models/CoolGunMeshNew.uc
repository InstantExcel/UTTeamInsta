//=============================================================================
// CoolGunMeshNew.
//=============================================================================
class CoolGunMeshNew expands actor;

#exec MESH IMPORT MESH=NewGunJRM ANIVFILE=Models\CoolGunMeshNew_a.3d DATAFILE=Models\CoolGunMeshNew_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=NewGunJRM X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=NewGunJRM SEQ=ALL    STARTFRAME=0 NUMFRAMES=52 RATE=24
#exec MESH SEQUENCE MESH=NewGunJRM SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=NewGunJRM MESH=NewGunJRM
#exec MESHMAP SCALE MESHMAP=NewGunJRM X=0.1 Y=0.1 Z=1.0

#exec TEXTURE IMPORT NAME=gnsknNew FILE=Textures\gnsknNew.bmp GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=NewGunJRM NUM=0 TEXTURE=gnsknNew




#exec TEXTURE IMPORT NAME=TMglss_0 FILE=Textures\glss_00.bmp GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=NewGunJRM NUM=3 TEXTURE=TMglss_0

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=NewGunJRM
}
//=============================================================================
// SSHOCKCKCKC.
//=============================================================================
class SSHOCKCKCKC expands actor;

#exec MESH IMPORT MESH=sshockm ANIVFILE=Models\SSHOCKCKCKC_a.3d DATAFILE=Models\SSHOCKCKCKC_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=sshockm X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=sshockm SEQ=ALL    STARTFRAME=0 NUMFRAMES=52 RATE=24
#exec MESH SEQUENCE MESH=sshockm SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=sshockm MESH=sshockm
#exec MESHMAP SCALE MESHMAP=sshockm X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=LoSpec508.png FILE=Textures\LoSpec508.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=sshockm NUM=0 TEXTURE=LoSpec508.png

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=sshockm
}
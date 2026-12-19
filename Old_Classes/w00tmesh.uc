//=============================================================================
// w00tmesh.
//=============================================================================
class w00tmesh expands Axes_Blender_UT;

#exec MESH IMPORT MESH=w00t ANIVFILE=Models\w00tmesh_a.3d DATAFILE=Models\w00tmesh_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=w00t X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=w00t SEQ=ALL    STARTFRAME=0 NUMFRAMES=250 RATE=24
#exec MESH SEQUENCE MESH=w00t SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=w00t MESH=w00t
#exec MESHMAP SCALE MESHMAP=w00t X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=Texture FILE=Textures\Texture.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=w00t NUM=0 TEXTURE=Texture

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=w00t
}
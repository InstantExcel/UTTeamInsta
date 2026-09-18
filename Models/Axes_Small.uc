//=============================================================================
// Axes_Small.
//=============================================================================
class Axes_Small expands actor;

#exec MESH IMPORT MESH=axes_small ANIVFILE=Models\Axes_Small_a.3d DATAFILE=Models\Axes_Small_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=axes_small X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=axes_small SEQ=ALL    STARTFRAME=0 NUMFRAMES=250 RATE=24
#exec MESH SEQUENCE MESH=axes_small SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=axes_small MESH=axes_small
#exec MESHMAP SCALE MESHMAP=axes_small X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=Texture FILE=Textures\Texture.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=axes_small NUM=0 TEXTURE=Texture

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=axes_small
}
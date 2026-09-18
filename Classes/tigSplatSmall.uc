//=============================================================================
// tigSplatSmall.
//=============================================================================
class tigSplatSmall expands tigEffect;

#exec MESH IMPORT MESH=tigSplatSm ANIVFILE=Models\tigSplatSmall_a.3d DATAFILE=Models\tigSplatSmall_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=tigSplatSm X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=tigSplatSm SEQ=BigStill      STARTFRAME=0  NUMFRAMES=1 RATE=24
#exec MESH SEQUENCE MESH=tigSplatSm SEQ=Splosm    STARTFRAME=0 NUMFRAMES=9 RATE=24

#exec MESHMAP NEW MESHMAP=tigSplatSm MESH=tigSplatSm
#exec MESHMAP SCALE MESHMAP=tigSplatSm X=0.2 Y=0.2 Z=0.4

#exec TEXTURE IMPORT NAME=tringsk0.bmp FILE=Textures\tringsk0.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=tigSplatSm NUM=0 TEXTURE=tringsk0.bmp


 simulated function PostBeginPlay()

 {
 
 Super.PostBeginPlay();

    PlayAnim('Splosm', 1.0);


    if (tigEffectSound != None)
            {
                PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
            }
            else
            {
                // Fallback in case defaultproperty failed to bind
                tigEffectSound = Sound(DynamicLoadObject("TeamInsta.Arghg.BigSplosm", class'Sound'));
                if (tigEffectSound != None)
                    PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
            }
    

 }


simulated function Tick( float DeltaTime )
{
	if ( Level.NetMode != NM_DedicatedServer )
	{
		ScaleGlow = (Lifespan/Default.Lifespan)*1.2;
		AmbientGlow = ScaleGlow * 210;
	}
}


simulated event AnimEnd()
{

Destroy();

}

defaultproperties
{
    
    
    MyTeam=0
    MultiSkinSlot=0
    LifeSpan=2
    TeamSkins(0)=Texture'TeamInsta.Skins.tringsk0'
    TeamSkins(1)=Texture'TeamInsta.Skins.tringsk1'
    TeamSkins(2)=Texture'TeamInsta.Skins.tringsk2'
    TeamSkins(3)=Texture'TeamInsta.Skins.tringsk3'
    TeamSkins(4)=Texture'TeamInsta.Skins.tringsk4'
    DrawType=DT_Mesh
    Style=STY_Translucent
    Mesh=tigSplatSm
    Skin=Texture'TeamInsta.Skins.tringsk3'

}
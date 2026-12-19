//=============================================================================
// SmallHit.
//=============================================================================
class tigSmallRicoHit expands tigEffect;

#exec MESH IMPORT MESH=RicoZappHit ANIVFILE=Models\RicoChetHitSmall_a.3d DATAFILE=Models\RicoChetHitSmall_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=RicoZappHit X=0 Y=0 Z=0 YAW=64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=RicoZappHit SEQ=Splat    STARTFRAME=0 NUMFRAMES=17 RATE=24
#exec MESH SEQUENCE MESH=RicoZappHit SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=RicoZappHit MESH=RicoZappHit
#exec MESHMAP SCALE MESHMAP=RicoZappHit X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=tringsk0.bmp FILE=Textures\tringsk0.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=RicoZappHit NUM=0 TEXTURE=tringsk0.bmp



simulated function PostBeginPlay()
{
    local rotator FixedRot;
    local float DrawScaleMult ;


    
    Super.PostBeginPlay();
    

    PlayAnim('Splat', 1.0);
    

    if (tigEffectSound != None)
            {
                PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
            }
            else
            {
                // Fallback in case defaultproperty failed to bind
                tigEffectSound = Sound(DynamicLoadObject("TeamInsta.Arghg.tigBleepsLonger", class'Sound'));
                if (tigEffectSound != None)
                    PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
            }
}

simulated function AnimEnd()
{
    Destroy();
}

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=RicoZappHit
    Style=STY_Translucent
    MultiSkin(0)=Texture'TeamInsta.Skins.glbskn_4' 
    Skin(0)=Texture'TeamInsta.Skins.glbskn_4' 
    bUnlit=True
    DrawScale=0.25
        TeamSkins(0)=Texture'TeamInsta.Skins.tringsk0'
        TeamSkins(1)=Texture'TeamInsta.Skins.tringsk1'
        TeamSkins(2)=Texture'TeamInsta.Skins.tringsk2'
        TeamSkins(3)=Texture'TeamInsta.Skins.tringsk3'
        TeamSkins(4)=Texture'TeamInsta.Skins.tringsk4'  
   tigEffectSound=Sound'TeamInsta.Arghg.tigBassyThumpKick'
   bNetTemporary=True
   bGameRelevant=False
   RemoteRole=ROLE_SimulatedProxy
   AmbientSound=Sound'TeamInsta.Arghg.tigSmallHit'
   SoundRadius=48
   SoundVolume=180
   SoundPitch=64
   
}
//=============================================================================
// tigHitBoomSplod.
//=============================================================================
class tigHitBoomSplod expands tigEffect;

#exec MESH IMPORT MESH=BoomSplodHi ANIVFILE=Models\tigHitBoomSplod_a.3d DATAFILE=Models\tigHitBoomSplod_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=BoomSplodHi X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=BoomSplodHi SEQ=Splat    STARTFRAME=0 NUMFRAMES=17 RATE=22
#exec MESH SEQUENCE MESH=BoomSplodHi SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24

#exec MESHMAP NEW MESHMAP=BoomSplodHi MESH=BoomSplodHi
#exec MESHMAP SCALE MESHMAP=BoomSplodHi X=0.1 Y=0.1 Z=0.2


simulated function PostBeginPlay()
{
    local rotator FixedRot;
    local float DrawScaleMult ;

    SoundPitch=32+FRand()*32;
    
    Super.PostBeginPlay();
    

    PlayAnim('Splat', 1.0);
    

    if (tigEffectSound != None)
            {
                PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
            }
            else
            {
                // Fallback in case defaultproperty failed to bind
                tigEffectSound = Sound(DynamicLoadObject("TeamInsta.Arghg.tigEnemySplat", class'Sound'));
                if (tigEffectSound != None)
                    PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
            }
}


defaultproperties
{
    DrawType=DT_Mesh
    Mesh=BoomSplodHi
    MultiSkinSlot=0;
    TeamSkins(0)=Texture'TeamInsta.Skins.tringsk0'
    TeamSkins(1)=Texture'TeamInsta.Skins.tringsk1'
    TeamSkins(2)=Texture'TeamInsta.Skins.tringsk2'
    TeamSkins(3)=Texture'TeamInsta.Skins.tringsk3'
    TeamSkins(4)=Texture'TeamInsta.Skins.tringsk4'  
    tigEffectSound=Sound'TeamInsta.Arghg.tigEnemySplat'
    Style=STY_Translucent
    bUnlit=True
    tigblipsloopAlt
    LifeSpan=2;
    DrawScale=1;
    ScaleGlow=0.5000
    bNetTemporary=True
    bGameRelevant=False
    RemoteRole=ROLE_SimulatedProxy
    AmbientSound=Sound'TeamInsta.Arghg.tigblipsloopAlt'
    SoundRadius=48
    SoundVolume=128
    SoundPitch=64
}
//=============================================================================
// SmallHit.
//=============================================================================
class tigSmallRicoHit expands tigEffect;

simulated function PostBeginPlay()
{
    local rotator FixedRot;
    local float DrawScaleMult;

    Super.PostBeginPlay();

    PlayAnim('Splat', 1.0);

    if (tigEffectSound != None)
    {
        PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
    }
    else
    {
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

//=============================================================================
// tigSmallRicoHit.uc
//=============================================================================
class tigSmallRicoHit expands tigEffect;

defaultproperties
{
    StartAnim='Splat'
    StartAnimRate=1.000000
    bDestroyOnAnimEnd=True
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
    tigEffectSound=Sound'TeamInsta.Arghg.tigSmallHit'
    //tigEffectSound=Sound'TeamInsta.Arghg.tigBassyThumpKick'
    bNetTemporary=True
    bGameRelevant=False
    RemoteRole=ROLE_SimulatedProxy
    //AmbientSound=Sound'TeamInsta.Arghg.tigSmallHit'
    SoundRadius=48
    SoundVolume=180
    SoundPitch=64
    LifeSpan=0.800000
    AmbientSound=None
}

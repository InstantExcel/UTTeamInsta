//=============================================================================
// tigGlowSmall.uc
//=============================================================================
class tigGlowSmall extends tigEffect;

defaultproperties
{
    bFadeDrawScale=True
    LifeSpan=2.500000
    Skin=Texture'TeamInsta.Skins.blingj4'
    Texture=Texture'TeamInsta.Skins.blingj4'
    DrawScale=1.50000
    DrawType=DT_Sprite
    Style=STY_Translucent
    LightType=LT_None
    bUnlit=True
    TeamSkins(0)=Texture'TeamInsta.Skins.blingj0'
    TeamSkins(1)=Texture'TeamInsta.Skins.blingj1'
    TeamSkins(2)=Texture'TeamInsta.Skins.blingj2'
    TeamSkins(3)=Texture'TeamInsta.Skins.blingj3'
    TeamSkins(4)=Texture'TeamInsta.Skins.blingj4'
    bNetTemporary=True
    RemoteRole=ROLE_SimulatedProxy
    tigEffectSound=Sound'TeamInsta.Arghg.tigHitFadeFade'
    SoundRadius=96
    SoundVolume=128
    SoundPitch=64
}

//=============================================================================
// tigSplatSmall.uc
//=============================================================================
class tigSplatSmall expands tigEffect;

defaultproperties
{
    StartAnim='Splosm'
    StartAnimRate=1.000000
    bDestroyOnAnimEnd=True
    bFadeScaleGlow=True
    MyTeam=0
    MultiSkinSlot=0
    LifeSpan=2
    ScaleGlow=1.200000
    TeamSkins(0)=Texture'TeamInsta.Skins.tringsk0'
    TeamSkins(1)=Texture'TeamInsta.Skins.tringsk1'
    TeamSkins(2)=Texture'TeamInsta.Skins.tringsk2'
    TeamSkins(3)=Texture'TeamInsta.Skins.tringsk3'
    TeamSkins(4)=Texture'TeamInsta.Skins.tringsk4'
    DrawType=DT_Mesh
    Style=STY_Translucent
    Mesh=tigSplatSm
    Skin=Texture'TeamInsta.Skins.tringsk3'
    tigEffectSound=Sound'TeamInsta.Arghg.BigSplosm'
}

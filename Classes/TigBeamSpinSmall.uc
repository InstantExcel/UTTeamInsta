//=============================================================================
// TigSpiralSmall.uc
//=============================================================================
class TigBeamSpinSmall expands tigEffect;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    PlayAnim('SpinOut', StartAnimRate);
}

defaultproperties
{
    StartAnim='SpinOut'
    StartAnimRate=0.700000
    bDestroyOnAnimEnd=True
    MyTeam=4
    MultiSkinSlot=0
    TeamSkins(0)=Texture'TeamInsta.Skins.glbskn_0'
    TeamSkins(1)=Texture'TeamInsta.Skins.glbskn_1'
    TeamSkins(2)=Texture'TeamInsta.Skins.glbskn_2'
    TeamSkins(3)=Texture'TeamInsta.Skins.glbskn_3'
    TeamSkins(4)=Texture'TeamInsta.Skins.glbskn_4'
    DrawType=DT_Mesh
    Mesh=BeamSpinMini
    Style=STY_Translucent
    bUnlit=True
    DrawScale=4.000000
    LifeSpan=2.000000
    ScaleGlow=1.000000
    bFadeDrawScale=True
    bNetTemporary=True
    bGameRelevant=False
    RemoteRole=ROLE_SimulatedProxy
    tigEffectSound=Sound'TeamInsta.Arghg.tigMedHit'
}
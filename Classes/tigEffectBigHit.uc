//=============================================================================
// tigEffectBigHit.uc
//=============================================================================
class tigEffectBigHit expands tigEffect;

defaultproperties
{
    StartAnim='Splosm'
    StartAnimRate=1.000000
    bDestroyOnAnimEnd=True
    bFadeScaleGlow=True
    Style=STY_Translucent
    MyTeam=0
    MultiSkinSlot=0
    TeamSkins(0)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.RedShield'
    TeamSkins(1)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.BlueShield'
    TeamSkins(2)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.GreenShield'
    TeamSkins(3)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.N_SHIELD'
    ScaleGlow=1.200000
    DrawScale=0.75
    DrawType=DT_Mesh
    Mesh=tigSplosm
    LifeSpan=2
    bNetTemporary=True
    RemoteRole=ROLE_SimulatedProxy
    tigEffectSound=Sound'TeamInsta.Arghg.BigSplosm'
}

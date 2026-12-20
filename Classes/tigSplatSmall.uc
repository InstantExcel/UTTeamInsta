//=============================================================================
// tigSplatSmall.uc
//=============================================================================
class tigSplatSmall expands tigEffect;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();

    if ( Level.NetMode != NM_DedicatedServer )
        PlayAnim('Splosm', StartAnimRate, 0.0);
}

defaultproperties
{
    StartAnim='Splosm'
    StartAnimRate=0.450000
    bDestroyOnAnimEnd=True
    bFadeScaleGlow=True
    MyTeam=0
    MultiSkinSlot=0
    LifeSpan=2.000000
    ScaleGlow=1.200000
    TeamSkins(0)=Texture'TeamInsta.Skins.beambolt_00'
    TeamSkins(1)=Texture'TeamInsta.Skins.beambolt_01'
    TeamSkins(2)=Texture'TeamInsta.Skins.beambolt_02'
    TeamSkins(3)=Texture'TeamInsta.Skins.beambolt_03'
    TeamSkins(4)=Texture'TeamInsta.Skins.beambolt_04'
    DrawType=DT_Mesh
    Style=STY_Translucent
    bUnlit=True
    Mesh=LodMesh'TeamInsta.tigSplatSm'
    Skin=Texture'TeamInsta.Skins.beambolt_03'
    tigEffectSound=Sound'TeamInsta.Arghg.BigSplosm'
}
//=============================================================================
// tigPlasmaSegment.uc
// Single line segment of a dendritic lightning tree.
//=============================================================================
class tigPlasmaSegment extends tigEffect;

defaultproperties
{
    bFadeScaleGlow=True
    bFadeDrawScale=False
    LifeSpan=0.70000
    DrawType=DT_Mesh
    Style=STY_Translucent
    bUnlit=True
    Mesh=LodMesh'TeamInsta.tigPlasmaLine'
    TeamSkins(0)=Texture'TeamInsta.Skins.beambolt_00'
    TeamSkins(1)=Texture'TeamInsta.Skins.beambolt_01'
    TeamSkins(2)=Texture'TeamInsta.Skins.beambolt_02'
    TeamSkins(3)=Texture'TeamInsta.Skins.beambolt_03'
    TeamSkins(4)=Texture'TeamInsta.Skins.beambolt_04'
    DrawScale=1.000000
    ScaleGlow=1.500000
    RemoteRole=ROLE_SimulatedProxy
    tigEffectSound=None
    AmbientSound=None
    SoundVolume=0
}
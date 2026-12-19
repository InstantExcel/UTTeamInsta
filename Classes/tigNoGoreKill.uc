//=============================================================================
// tigNoGoreKill.uc
//=============================================================================
class tigNoGoreKill extends tigTeamKill;

defaultproperties
{
      TimeCurve=2.000000
      bClientAnim=True
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=0.500000
      DrawType=DT_Mesh
      Style=STY_Modulated
      Texture=None
      Skin=Texture'TeamInsta.Skins.tigNoGoreShadow'
      Fatness=110
      bUnlit=False
      bMeshEnviroMap=False
      ScaleGlow=0.2
      tigEffectSound=None
}

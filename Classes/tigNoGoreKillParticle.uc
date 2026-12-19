//=============================================================================
// tigNoGoreKillParticle.uc
//=============================================================================
class tigNoGoreKillParticle extends tigNoGoreKill;

defaultproperties
{
      bClientAnim=True
      RemoteRole=ROLE_SimulatedProxy
      bParticles=True
      Style=STY_Modulated
      Texture=Texture'TeamInsta.Skins.ShadowBallFx'
      DrawScale=0.0125
      bMeshEnviroMap=False
      tigEffectSound=None
      ScaleGlow=4
}

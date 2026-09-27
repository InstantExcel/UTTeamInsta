//=============================================================================
//Scaling fx
//=============================================================================
class tigNoGoreKill extends tigTeamKill ;

 #exec TEXTURE IMPORT NAME=tigNoGoreShadow FILE=Textures\tigNoGoreShadow.pcx GROUP=Skins FLAGS=2
 #exec TEXTURE IMPORT NAME=tigNoGoreShadowParticle FILE=Textures\tigNoGoreShadowParticle.pcx GROUP=Skins FLAGS=2


 


defaultproperties
{

      TimeCurve=2.000000
      bClientAnim=True
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=0.500000
      DrawType=DT_Mesh
      Style=STY_Modulated
      Texture=Texture'TeamInsta.Skins.tigNoGoreShadow'
      Skin=Texture'TeamInsta.Skins.tigNoGoreShadow'
      Fatness=110
      bUnlit=True
      bMeshEnviroMap=False
      ScaleGlow=4
      tigEffectSound=None
}

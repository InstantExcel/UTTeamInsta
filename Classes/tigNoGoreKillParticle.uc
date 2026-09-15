//=============================================================================
//Scaling fx
//=============================================================================
class tigNoGoreKillParticle extends tigNoGoreKill  ;

 #exec TEXTURE IMPORT NAME=tigNoGoreShadow FILE=Textures\tigNoGoreShadow.pcx GROUP=Skins FLAGS=2
 #exec TEXTURE IMPORT NAME=tigNoGoreShadowParticle FILE=Textures\tigNoGoreShadowParticle.pcx GROUP=Skins FLAGS=2
 #exec TEXTURE IMPORT NAME=ShadowBallFx FILE=Textures\ShadowBallFx.pcx  GROUP=Skins MIPS=0 FLAGS=2 BTC=0


defaultproperties
{

      
      
      bClientAnim=True
      RemoteRole=ROLE_SimulatedProxy
      bParticles=True
      Style=STY_Modulated
      Texture=Texture'TeamInsta.Skins.ShadowBallFx'
      DrawScale=0.125
      bMeshEnviroMap=False
      tigEffectSound=None
      ScaleGlow=4
}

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
      MUltiSSkin=Texture'TeamInsta.Skins.tigNoGoreShadow'
      MultiSkins[0] = Texture'TeamInsta.Skins.tigNoGoreShadow'
      MultiSkins[1] = Texture'TeamInsta.Skins.tigNoGoreShadow'
      MultiSkins[2] = Texture'TeamInsta.Skins.tigNoGoreShadow'
      MultiSkins[3] = Texture'TeamInsta.Skins.tigNoGoreShadow'
      MultiSkins[4] = Texture'TeamInsta.Skins.tigNoGoreShadow'
      MultiSkins[5] = Texture'TeamInsta.Skins.tigNoGoreShadow'
      Fatness=150
      bUnlit=True
      bMeshEnviroMap=False
      ScaleGlow=4
      tigEffectSound=
}

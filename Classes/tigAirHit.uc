//=============================================================================
// tigAirHit.uc
//=============================================================================
class tigAirHit extends tigEffect;

defaultproperties
{
      NumMultiSkins=2
      TimeCurve=2.000000
      bFadeScaleGlow=True
      bFadeDrawScale=True
      bFadeLight=True
      Physics=PHYS_Rotating
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=1.500000
      DrawType=DT_Mesh
      Mesh=LodMesh'TeamInsta.jtglobu'
      DrawScale=20.000000
      bUnlit=True
      MultiSkins(0)=Texture'TeamInsta.Skins.glbskn_0'
      MultiSkins(1)=Texture'TeamInsta.Skins.glbskn_0'
      TeamSkins(0)=Texture'TeamInsta.Skins.glbskn_0'
      TeamSkins(1)=Texture'TeamInsta.Skins.glbskn_1'
      TeamSkins(2)=Texture'TeamInsta.Skins.glbskn_2'
      TeamSkins(3)=Texture'TeamInsta.Skins.glbskn_3'
      TeamSkins(4)=Texture'TeamInsta.Skins.glbskn_4'
      LightBrightness=255
      LightRadius=96
      bFixedRotationDir=True
      RotationRate=(Pitch=50000,Yaw=5000)
      DesiredRotation=(Pitch=30000,Yaw=3000)
      tigEffectSound=Sound'TeamInsta.Arghg.tigRicochet'
}

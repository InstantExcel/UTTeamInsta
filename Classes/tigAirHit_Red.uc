//=============================================================================
//Bling.Uc
//=============================================================================
class tigAirHit_Red extends tigEffect;



var() float TimeCurve;

simulated event Tick(float DeltaTime)
{
    local float TimeAlpha;

    if( Level.NetMode != NM_DedicatedServer )
    {
        TimeAlpha = FClamp(LifeSpan / default.LifeSpan, 0, 1);
        DrawScale = default.DrawScale * (TimeAlpha ** TimeCurve);
        ScaleGlow = default.ScaleGlow * (TimeAlpha ** TimeCurve);
        LightRadius = float(default.LightRadius) * (TimeAlpha ** TimeCurve);
        LightBrightness = float(default.LightBrightness) * (TimeAlpha ** TimeCurve);
    }
}

defaultproperties
{
      TimeCurve=2.000000
      Physics=PHYS_Rotating
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=1.000000
      DrawType=DT_Mesh
      Mesh=LodMesh'TeamInsta.jtglobu'
      DrawScale=20.000000
      bUnlit=True
      MultiSkins(0)=Texture'TeamInsta.Skins.glbskn_0'
      MultiSkins(1)=Texture'TeamInsta.Skins.glbskn_0'
      LightBrightness=255
      LightRadius=64
      bFixedRotationDir=True
      RotationRate=(Pitch=50000,Yaw=5000)
      DesiredRotation=(Pitch=30000,Yaw=3000)
}

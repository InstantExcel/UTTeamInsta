//=============================================================================
//Bling.Uc
//=============================================================================
class tigAirHit extends tigEffect;

var Sound BigSplodSound;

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


function SetTeam(byte NewTeam)
{

    

    if ( NewTeam >=0  &&  NewTeam  <4  )        
    {
    MyTeam = NewTeam;
    }
    else
    {
    MyTeam=4;
    }

    Texture= TeamSkins[MyTeam];
    Skin= TeamSkins[MyTeam];
    MultiSkins[0]= TeamSkins[MyTeam];
    MultiSkins[1]= TeamSkins[MyTeam];

}


simulated function PostBeginPlay()
{
    Super(Projectile).PostBeginPlay();
    
    if (BigSplodSound != None)
            {
                PlaySound(BigSplodSound, SLOT_None, 4.0,, 2000.0);
            }
            else
            {
                // Fallback in case defaultproperty failed to bind
                BigSplodSound = Sound(DynamicLoadObject("TeamInsta.Arghg.tigRicochet", class'Sound'));
                if (BigSplodSound != None)
                    PlaySound(BigSplodSound, SLOT_None, 4.0,, 2000.0);
            }
    

 }


defaultproperties
{
      TimeCurve=2.000000
      Physics=PHYS_Rotating
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=3.000000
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
}

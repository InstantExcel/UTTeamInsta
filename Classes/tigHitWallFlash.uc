//=============================================================================
// :: Wall Hit FX 
//=============================================================================
class tigHitWallFlash extends tigCoronaEffect;


simulated function PostBeginPlay()
{
    Super(Projectile).PostBeginPlay();
    

 }

defaultproperties
{
      CoronaTimeCurve=4.000000
      RemoteRole=ROLE_None
      LifeSpan=0.500000
      Skin=Texture'TeamInsta.Skins.blingj0'
      DrawScale=2.000000
      LightType=LT_Steady
      LightHue=2
      LightEffect=LE_NonIncidence
      bCorona=True
      tigEffectSound=none
    TeamSkins(0)=Texture'TeamInsta.Skins.blingj0'
    TeamSkins(1)=Texture'TeamInsta.Skins.blingj1'
    TeamSkins(2)=Texture'TeamInsta.Skins.blingj2'
    TeamSkins(3)=Texture'TeamInsta.Skins.blingj3'
    TeamSkins(4)=Texture'TeamInsta.Skins.blingj4' 


}

//=============================================================================
// :: Wall Hit FX 
//=============================================================================
class tigHitWallFlash extends tigCoronaEffect;


var sound tigRicochet;

simulated function PostBeginPlay()
{
    Super(Projectile).PostBeginPlay();
    
    
    if (tigRicochet != None)
            {
                PlaySound(tigRicochet, SLOT_None, 4.0,, 2000.0);
            }
            else
            {
                // Fallback in case defaultproperty failed to bind
            tigRicochet       = Sound(DynamicLoadObject("TeamInsta.Arghg.tigRicochet", class'Sound'));

                if (tigRicochet != None)
                    PlaySound(tigRicochet, SLOT_None, 4.0,, 2000.0);
            }
    

 }

defaultproperties
{
      CoronaTimeCurve=4.000000
      RemoteRole=ROLE_None
      LifeSpan=2.000000
      Skin=Texture'TeamInsta.Skins.bigbling0'
      DrawScale=3.000000
      LightType=LT_Steady
      LightHue=2
      LightEffect=LE_NonIncidence
      bCorona=True
      tigRicochet=Sound'TeamInsta.Arghg.tigMedHit'
}

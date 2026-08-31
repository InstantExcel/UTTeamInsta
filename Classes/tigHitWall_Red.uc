//=============================================================================
//Bling.Uc
//=============================================================================
class tigHitWall_Red extends tigCoronaEffect;

var() float LightCurve;
var() class<Effects> FlashClass;

simulated event PostBeginPlay()
{
    Super.PostBeginPlay();

    if( FlashClass != None && Level.NetMode != NM_DedicatedServer )
    {
        Spawn(FlashClass);
    }
}

simulated event Tick(float DeltaTime)
{
    local float TimeAlpha;

    if( Level.NetMode != NM_DedicatedServer )
    {
        TimeAlpha = FClamp(LifeSpan / default.LifeSpan, 0, 1);
        //LightRadius = float(default.LightRadius) * (TimeAlpha ** LightCurve); // FUGLY!
        LightBrightness = float(default.LightBrightness) * (TimeAlpha ** LightCurve);
    }
}

defaultproperties
{
      LightCurve=2.000000
      FlashClass=Class'TeamInsta.tigHitWallFlash_Red'
      CoronaTimeCurve=4.000000
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=4.000000
      Skin=Texture'TeamInsta.Skins.blingj0'
      DrawScale=4.000000
      SpriteProjForward=30.000000
      LightType=LT_Steady
      LightEffect=LE_NonIncidence
      LightBrightness=255
      LightRadius=8
      LightPeriod=255
      bCorona=True
}

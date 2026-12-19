//=============================================================================
//Bling.Uc
//=============================================================================
class tigHitWall extends tigCoronaEffect;

var float LightCurve;
var() class<tigCoronaEffect> FlashClass;
var() class<tigCoronaEffect> GlowClass;



simulated event PostBeginPlay()
{
    local tigCoronaEffect FlashEffect;
    local tigEffect GlowEffect;


    Super.PostBeginPlay();

    if( FlashClass != None && Level.NetMode != NM_DedicatedServer )
    {
        FlashEffect = Spawn(FlashClass);
        if (FlashEffect != None)
        {
            FlashEffect.SetTeam(MyTeam); 
        }
    }

        if( GlowClass != None && Level.NetMode != NM_DedicatedServer )
    {
        GlowEffect = Spawn(GlowClass);
        if (GlowEffect != None)
        {
            GlowEffect.SetTeam(MyTeam); 
        }
    }
}

simulated event Tick(float DeltaTime)
{
    local float TimeAlpha;

    if( Level.NetMode != NM_DedicatedServer )
    {
        TimeAlpha = FClamp(LifeSpan / default.LifeSpan, 0, 1);
        
        LightBrightness = float(default.LightBrightness) * (TimeAlpha ** LightCurve);
    }
}

defaultproperties
{
      LightCurve=2.000000
      FlashClass=Class'TeamInsta.tigHitWallFlash'
      GlowClass=Class'TeamInsta.tigGlowSmall'
      CoronaTimeCurve=2.000000
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=1.000000
      Skin=Texture'TeamInsta.Skins.blingj0'
      DrawScale=4.000000
      SpriteProjForward=30.000000
      LightType=LT_Steady
      LightEffect=LE_NonIncidence
      LightBrightness=220
      LightRadius=6
      LightPeriod=255
      bCorona=True
}

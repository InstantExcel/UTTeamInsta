//=============================================================================
// tigHitWall.uc
//=============================================================================
class tigHitWall extends tigCoronaEffect;

var() class<tigCoronaEffect> FlashClass;
var() class<tigEffect> GlowClass;
var bool bExtrasSpawned;


function AutoSetTeam()
{
    // Wait for caller to call SetTeam(MyTeam) explicitly
}

function SetTeam(byte NewTeam)
{
    local tigCoronaEffect FlashEffect;
    local tigEffect GlowEffect;

    Super.SetTeam(NewTeam);

    if ( !bExtrasSpawned && Level.NetMode != NM_DedicatedServer )
    {
        bExtrasSpawned = True;

        if ( FlashClass != None )
        {
            FlashEffect = Spawn(FlashClass);
            if ( FlashEffect != None )
                FlashEffect.SetTeam(MyTeam);
        }

        if ( GlowClass != None )
        {
            GlowEffect = Spawn(GlowClass);
            if ( GlowEffect != None )
                GlowEffect.SetTeam(MyTeam);
        }
    }
}

defaultproperties
{
      bExtrasSpawned=False
      bFadeLight=True
      TimeCurve=2.000000
      FlashClass=Class'TeamInsta.tigHitWallFlash'
      GlowClass=Class'TeamInsta.tigGlowSmall'
      CoronaTimeCurve=2.000000
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=1.000000
      Skin=Texture'TeamInsta.Skins.blingj4'
      DrawScale=4.000000
      SpriteProjForward=30.000000
      LightType=LT_Steady
      LightEffect=LE_NonIncidence
      LightBrightness=220
      LightRadius=6
      LightPeriod=255
      bCorona=True
}
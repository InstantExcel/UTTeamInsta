// ============================================================================
//  tigCoronaEffect.uc ::
// ============================================================================
class tigCoronaEffect extends tigEffect
    abstract;


var tigCoronaEffect NextCorona;
var() bool bCoronaLifeSpan;
var() float CoronaTimeCurve;
var() float CoronaMinScale;
var() float CoronaMaxScale;
var() float CoronaFadeSpeed;
var() byte MyColour[5];
var int CoronaFrame;

// :: Set Light Colour ::: 

function SetTeam(byte NewTeam)
{
    Super.SetTeam(NewTeam);          
    LightHue = MyColour[MyTeam];    
}

simulated event PostBeginPlay()
{
    // add to linked list
    if( bCorona && Level.NetMode != NM_DedicatedServer )
    {
        NextCorona = class'tigCoronaEffect'.default.NextCorona;
        class'tigCoronaEffect'.default.NextCorona = self;

        // Newly spawned coronas are hidden
        ScaleGlow = 0;
    }

    Super.PostBeginPlay();
}


simulated event Destroyed()
{
    local tigCoronaEffect E;

    // remove from linked list
    if( bCorona && Level.NetMode != NM_DedicatedServer )
    {
        if( class'tigCoronaEffect'.default.NextCorona == self )
            class'tigCoronaEffect'.default.NextCorona = NextCorona;
        else
        {
            for( E=class'tigCoronaEffect'.default.NextCorona; E!=None; E=E.NextCorona )
            {
                if( E.NextCorona == self )
                {
                    E.NextCorona = NextCorona;
                    return;
                }
            }
        }
    }

    Super.Destroyed();
}

defaultproperties
{
      NextCorona=None
      bCoronaLifeSpan=True
      CoronaTimeCurve=1.000000
      CoronaMinScale=0.330000
      CoronaMaxScale=10.000000
      CoronaFadeSpeed=4.000000
      CoronaFrame=0

    TeamSkins(0)=Texture'TeamInsta.Skins.bigbling0'
    TeamSkins(1)=Texture'TeamInsta.Skins.bigbling1'
    TeamSkins(2)=Texture'TeamInsta.Skins.bigbling2'
    TeamSkins(3)=Texture'TeamInsta.Skins.bigbling3'
    TeamSkins(4)=Texture'TeamInsta.Skins.bigbling4' 
    tigEffectSound=None
    MyColour(0)=0
    MyColour(1)=155
    MyColour(2)=99
    MyColour(3)=35
    MyColour(4)=210
     
}

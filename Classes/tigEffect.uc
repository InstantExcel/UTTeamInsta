// ============================================================================
// Team Instagib Effect Base Class
// :: Unified team color/skins, sounds, one-shot anims, and lifespan fading
// ============================================================================
class tigEffect extends Effects
    abstract;

var byte MyTeam;
var() texture TeamSkins[5];
var() byte MyColour[5];
var() int MultiSkinSlot;
var() int NumMultiSkins;

var() sound tigEffectSound;
var() float EffectSoundVolume;
var() float EffectSoundRadius;

var() name StartAnim;
var() float StartAnimRate;
var() bool bDestroyOnAnimEnd;

var() bool bFadeScaleGlow;
var() bool bFadeDrawScale;
var() bool bFadeLight;
var() float TimeCurve;

static function byte ClampTeam(byte NewTeam)
{
    if ( NewTeam < 4 )
        return NewTeam;
    return 4;
}

function SetTeam(byte NewTeam)
{
    local int i;

    MyTeam = ClampTeam(NewTeam);
    Texture = TeamSkins[MyTeam];
    Skin = TeamSkins[MyTeam];
    for (i = 0; i < NumMultiSkins; i++)
        MultiSkins[MultiSkinSlot + i] = TeamSkins[MyTeam];

    if (LightType != LT_None)
        LightHue = MyColour[MyTeam];
}

function AutoSetTeam()
{
    MyTeam = 4;
    if (Instigator != None && Instigator.PlayerReplicationInfo != None)
    {
        MyTeam = ClampTeam(Instigator.PlayerReplicationInfo.Team);
    }
    SetTeam(MyTeam);
}

simulated function PostBeginPlay()
{
    AutoSetTeam();

    if (StartAnim != '')
        PlayAnim(StartAnim, StartAnimRate);

    if (tigEffectSound != None)
        PlaySound(tigEffectSound, SLOT_None, EffectSoundVolume,, EffectSoundRadius);
}

simulated event AnimEnd()
{
    if (bDestroyOnAnimEnd)
        Destroy();
}

simulated event Tick(float DeltaTime)
{
    local float TimeAlpha, Curved;

    if ( Level.NetMode != NM_DedicatedServer && default.LifeSpan > 0 )
    {
        if (bFadeScaleGlow || bFadeDrawScale || bFadeLight)
        {
            TimeAlpha = FClamp(LifeSpan / default.LifeSpan, 0, 1);
            if (TimeCurve == 1.0)
                Curved = TimeAlpha;
            else
                Curved = TimeAlpha ** TimeCurve;

            if (bFadeScaleGlow)
            {
                ScaleGlow = default.ScaleGlow * Curved;
                AmbientGlow = ScaleGlow * 210;
            }
            if (bFadeDrawScale)
                DrawScale = default.DrawScale * Curved;
            if (bFadeLight)
            {
                LightBrightness = float(default.LightBrightness) * Curved;
                LightRadius = float(default.LightRadius) * Curved;
            }
        }
    }
}

defaultproperties
{
    MyTeam=4
    MultiSkinSlot=0
    NumMultiSkins=1
    TeamSkins(0)=Texture'TeamInsta.Skins.gnskn2t_0'
    TeamSkins(1)=Texture'TeamInsta.Skins.gnskn2t_1'
    TeamSkins(2)=Texture'TeamInsta.Skins.gnskn2t_2'
    TeamSkins(3)=Texture'TeamInsta.Skins.gnskn2t_3'
    TeamSkins(4)=Texture'TeamInsta.Skins.gnskn2'
    MyColour(0)=0
    MyColour(1)=155
    MyColour(2)=99
    MyColour(3)=35
    MyColour(4)=210
    tigEffectSound=Sound'TeamInsta.Arghg.BigSplosm'
    EffectSoundVolume=4.000000
    EffectSoundRadius=2000.000000
    StartAnim=''
    StartAnimRate=1.000000
    bDestroyOnAnimEnd=False
    bFadeScaleGlow=False
    bFadeDrawScale=False
    bFadeLight=False
    TimeCurve=1.000000
}

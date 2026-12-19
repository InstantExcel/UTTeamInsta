//=============================================================================
//Bling.Uc
//=============================================================================
class tigGlowSmall extends tigEffect;



 simulated function PostBeginPlay()

 {
 
 Super.PostBeginPlay();

        if (tigEffectSound != None)
            {
                PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
            }

    

 }

simulated event Tick(float DeltaTime)
{
    local float TimeAlpha;
    local float dsmult;
    if( Level.NetMode != NM_DedicatedServer )
    {
        TimeAlpha =  FClamp(LifeSpan / default.LifeSpan, 0, 1);
        
        DrawScale = float(default.DrawScale) *TimeAlpha;
    }
}



defaultproperties
{
    LifeSpan=2.500000
    Skin=Texture'TeamInsta.Skins.blingj0'
    Texture=Texture'TeamInsta.Skins.blingj0'
    DrawScale=1.50000
    DrawType=DT_Sprite
    Style=STY_Translucent
    LightType=LT_None
    bUnlit=True
    TeamSkins(0)=Texture'TeamInsta.Skins.blingj0'
    TeamSkins(1)=Texture'TeamInsta.Skins.blingj1'
    TeamSkins(2)=Texture'TeamInsta.Skins.blingj2'
    TeamSkins(3)=Texture'TeamInsta.Skins.blingj3'
    TeamSkins(4)=Texture'TeamInsta.Skins.blingj4' 
    bNetTemporary=True
    RemoteRole=ROLE_SimulatedProxy
    tigEffectSound=Sound'TeamInsta.Arghg.tigHitFadeFade'

    //AmbientSound=Sound'TeamInsta.Arghg.tigblipsloopAlt'
    SoundRadius=96
    SoundVolume=128
    SoundPitch=64
}
//=============================================================================
// tigHitBoomSplod.
//=============================================================================
class tigHitBoomSplod expands tigEffect;

simulated function PostBeginPlay()
{
    SoundPitch = 48 + FRand() * 24;

    Super.PostBeginPlay();

    PlayAnim('Splat', 1.0);

    if (tigEffectSound != None)
    {
        PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
    }
}

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=BoomSplodHi
    MultiSkinSlot=0
    TeamSkins(0)=Texture'TeamInsta.Skins.tringsk0'
    TeamSkins(1)=Texture'TeamInsta.Skins.tringsk1'
    TeamSkins(2)=Texture'TeamInsta.Skins.tringsk2'
    TeamSkins(3)=Texture'TeamInsta.Skins.tringsk3'
    TeamSkins(4)=Texture'TeamInsta.Skins.tringsk4'
    tigEffectSound=Sound'TeamInsta.Arghg.tigBassyThumpKick'
    Style=STY_Translucent
    bUnlit=True
    LifeSpan=2
    DrawScale=1
    ScaleGlow=0.5000
    bNetTemporary=True
    bGameRelevant=False
    RemoteRole=ROLE_SimulatedProxy
    AmbientSound=Sound'TeamInsta.Arghg.tigblipsloopAlt'
    SoundRadius=96
    SoundVolume=128
    SoundPitch=64
}

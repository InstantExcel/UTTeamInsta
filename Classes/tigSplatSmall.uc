//=============================================================================
// tigSplatSmall.
//=============================================================================
class tigSplatSmall expands tigEffect;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();

    PlayAnim('Splosm', 1.0);

    if (tigEffectSound != None)
    {
        PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
    }
    else
    {
        tigEffectSound = Sound(DynamicLoadObject("TeamInsta.Arghg.BigSplosm", class'Sound'));
        if (tigEffectSound != None)
            PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
    }
}

simulated function Tick( float DeltaTime )
{
    if ( Level.NetMode != NM_DedicatedServer )
    {
        ScaleGlow = (Lifespan/Default.Lifespan)*1.2;
        AmbientGlow = ScaleGlow * 210;
    }
}

simulated event AnimEnd()
{
    Destroy();
}

defaultproperties
{
    MyTeam=0
    MultiSkinSlot=0
    LifeSpan=2
    TeamSkins(0)=Texture'TeamInsta.Skins.tringsk0'
    TeamSkins(1)=Texture'TeamInsta.Skins.tringsk1'
    TeamSkins(2)=Texture'TeamInsta.Skins.tringsk2'
    TeamSkins(3)=Texture'TeamInsta.Skins.tringsk3'
    TeamSkins(4)=Texture'TeamInsta.Skins.tringsk4'
    DrawType=DT_Mesh
    Style=STY_Translucent
    Mesh=tigSplatSm
    Skin=Texture'TeamInsta.Skins.tringsk3'
}

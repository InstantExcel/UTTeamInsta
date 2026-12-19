//=============================================================================
// TigSplodBlob.
//=============================================================================
class TigSplodBlob expands tigEffect;

var sound BigSplodSound;

simulated function PostBeginPlay()
{
    Super(Projectile).PostBeginPlay();

    PlayAnim('Kersplode', 1.2);

    if (BigSplodSound != None)
    {
        PlaySound(BigSplodSound, SLOT_None, 4.0,, 2000.0);
    }
    else
    {
        BigSplodSound = Sound(DynamicLoadObject("TeamInsta.Arghg.tigMedHit", class'Sound'));
        if (BigSplodSound != None)
            PlaySound(BigSplodSound, SLOT_None, 4.0,, 2000.0);
    }
}

simulated function AnimEnd()
{
    Destroy();
}

defaultproperties
{
    MyTeam=4
    MultiSkinSlot=0
    TeamSkins(0)=Texture'TeamInsta.Skins.gnskn2t_0'
    TeamSkins(1)=Texture'TeamInsta.Skins.gnskn2t_1'
    TeamSkins(2)=Texture'TeamInsta.Skins.gnskn2t_2'
    TeamSkins(3)=Texture'TeamInsta.Skins.gnskn2t_3'
    TeamSkins(4)=Texture'TeamInsta.Skins.gnskn2'
    DrawType=DT_Mesh
    Mesh=Blobber
    Style=STY_Translucent
    bUnlit=True
    Speed=0.000000
    MaxSpeed=0.000000
    DrawScale=40
    LifeSpan=4.000000
    InitialLifeSpan=2.800000
    ScaleGlow=1.000000
    bNetTemporary=True
    bGameRelevant=False
    RemoteRole=ROLE_SimulatedProxy
    BigSplodSound='TeamInsta.Arghg.tigMedHit'
}

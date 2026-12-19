//=============================================================================
// tigWallBlob.uc :: Masked unlit sprite bursting outward from wall trace hit
//=============================================================================
class tigWallBlob extends tigEffect;

var() float MinSpeed;
var() float MaxSpeed;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    DrawScale = FMin(DrawScale, 0.5); // :: Don't exceed 50% Scale... ::
    Velocity = Vector(Rotation) * (MinSpeed + FRand() * (MaxSpeed - MinSpeed));
}

defaultproperties
{
    MinSpeed=180.000000
    MaxSpeed=380.000000
    Physics=PHYS_Falling
    bCollideWorld=True
    bCollideActors=False
    DrawType=DT_Sprite
    Style=STY_Masked
    bUnlit=True
    bFadeDrawScale=True
    LifeSpan=0.800000
    DrawScale=0.2500000
    RemoteRole=ROLE_None
    tigEffectSound=None
    Texture=Texture'TeamInsta.Effect.tgsmlBlob00'
    Skin=Texture'TeamInsta.Effect.tgsmlBlob00'
    TeamSkins(0)=Texture'TeamInsta.Effect.tgsmlBlob00'
    TeamSkins(1)=Texture'TeamInsta.Effect.tgsmlBlob01'
    TeamSkins(2)=Texture'TeamInsta.Effect.tgsmlBlob02'
    TeamSkins(3)=Texture'TeamInsta.Effect.tgsmlBlob03'
    TeamSkins(4)=Texture'TeamInsta.Effect.tgsmlBlob04'
}
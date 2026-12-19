//=============================================================================
// tigRicoTrail.uc :: Snow-like translucent sprite drifting behind ricochets
//=============================================================================
class tigRicoTrail extends tigEffect;

var float DriftSpeed;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();

    // Gentle random horizontal drift + slow downward float like snow
    Velocity.X = (FRand() - 0.5) * DriftSpeed;
    Velocity.Y = (FRand() - 0.5) * DriftSpeed;
    Velocity.Z = -(15.0 + FRand() * 25.0);
}

defaultproperties
{
    DriftSpeed=30.000000
    Physics=PHYS_Projectile
    bCollideWorld=False
    bCollideActors=False
    DrawType=DT_Sprite
    Style=STY_Translucent
    bUnlit=True
    bFadeScaleGlow=True
    LifeSpan=1.000000
    ScaleGlow=1.000000
    DrawScale=0.350000
    RemoteRole=ROLE_None
    tigEffectSound=None
    Texture=Texture'TeamInsta.Effect.tgTrail00'
    Skin=Texture'TeamInsta.Effect.tgTrail00'
    TeamSkins(0)=Texture'TeamInsta.Effect.tgTrail00'
    TeamSkins(1)=Texture'TeamInsta.Effect.tgTrail01'
    TeamSkins(2)=Texture'TeamInsta.Effect.tgTrail02'
    TeamSkins(3)=Texture'TeamInsta.Effect.tgTrail03'
    TeamSkins(4)=Texture'TeamInsta.Effect.tgTrail04'
}
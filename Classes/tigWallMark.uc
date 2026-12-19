//=============================================================================
// tigWallMark.uc :: Modulated wall scorch decal for beam impacts
//=============================================================================
class tigWallMark extends Decal;

simulated function BeginPlay()
{
    Super.BeginPlay();
    // Optional: slightly randomize size & roll so marks don't look identical
    DrawScale = default.DrawScale * (0.85 + FRand() * 0.30);
    // AttachDecal aligns to the surface using the actor's Rotation
    AttachDecal(100, vector(Rotation));
}

defaultproperties
{
    Texture=Texture'TeamInsta.Skins.tigHitOverlayBig'
    Style=STY_Modulated
    DrawScale=1.000000
    MultiDecalLevel=4
    LifeSpan=30.000000
    RemoteRole=ROLE_None
}
//=============================================================================
// TigBeamSpiralMini.uc
// Traveling mini spiral spawned along beams longer than 2048 uu.
//=============================================================================
class TigBeamSpiralMini extends tigEffect;

var vector StartLoc;
var vector EndLoc;
var float TotalDist;
var float TravelSpeed;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    LoopAnim('SpinOut', StartAnimRate);

}


simulated function InitBeamSpiral(vector InStart, vector InEnd, byte TeamNum)
{
    local vector BeamDir;

    StartLoc  = InStart;
    EndLoc    = InEnd;
    TotalDist = VSize(EndLoc - StartLoc);

    SetTeam(TeamNum);

    if (TotalDist <= 1.0)
    {
        Destroy();
        return;
    }

    BeamDir = (EndLoc - StartLoc) / TotalDist;
    SetRotation(rotator(BeamDir));

    SetPhysics(PHYS_Projectile);
    Velocity = BeamDir * TravelSpeed;

    // Only despawn once it reaches near the hit location (+ small buffer)
    LifeSpan = (TotalDist / TravelSpeed) + 0.1;

    LoopAnim('SpinOut', StartAnimRate);
    ScaleGlow = 0.0;
}

simulated function Tick(float DeltaTime)
{
    local float DistTraveled, Frac;

    Super.Tick(DeltaTime);

    if (TotalDist <= 1.0)
        return;

    DistTraveled = VSize(Location - StartLoc);
    Frac = FClamp(DistTraveled / TotalDist, 0.0, 1.0);

    // 0% = 0.0 (invisible), 50% = 1.0 (fully visible), 100% = 0.0 (invisible)
    ScaleGlow = Sin(Frac * 3.1415926);

    if (DistTraveled >= TotalDist - 32.0)
        Destroy();
}

defaultproperties
{
    TravelSpeed=5560.000000
    StartAnim='SpinOut'
    StartAnimRate=1.200000
    bDestroyOnAnimEnd=False
    Physics=PHYS_Projectile
    bCollideWorld=False
    bCollideActors=False
    MyTeam=4
    MultiSkinSlot=0
    TeamSkins(0)=Texture'TeamInsta.Skins.glbskn_0'
    TeamSkins(1)=Texture'TeamInsta.Skins.glbskn_1'
    TeamSkins(2)=Texture'TeamInsta.Skins.glbskn_2'
    TeamSkins(3)=Texture'TeamInsta.Skins.glbskn_3'
    TeamSkins(4)=Texture'TeamInsta.Skins.glbskn_4'
    DrawType=DT_Mesh
    Mesh=Spiral_Fire_Beam
    Style=STY_Translucent
    bUnlit=True
    DrawScale=2.000000
    ScaleGlow=0.000000
    LifeSpan=10.000000
    bNetTemporary=True
    bGameRelevant=False
    RemoteRole=ROLE_SimulatedProxy
    tigEffectSound=None
}
//=============================================================================
// tigShockBeam.uc
//=============================================================================
class tigShockBeam extends tigEffect;

var vector MoveAmount;
var int NumPuffs;

replication
{
    unreliable if( Role==ROLE_Authority )
        MoveAmount, NumPuffs;
}

simulated function PostBeginPlay()
{
    if ( Level.NetMode != NM_DedicatedServer )
        SetTimer(0.025, false); // 2x faster propagation (was 0.05)
}

simulated function Timer()
{
    local tigShockBeam r;

    if (NumPuffs > 0)
    {
        r = Spawn(class'TeamInsta.tigShockBeam',,,Location+MoveAmount);
        r.RemoteRole = ROLE_None;
        r.NumPuffs = NumPuffs - 1;
        r.MoveAmount = MoveAmount;
        r.SetTeam(MyTeam);
    }
}

defaultproperties
{
      bFadeScaleGlow=True
      MoveAmount=(X=0.000000,Y=0.000000,Z=0.000000)
      NumPuffs=0
      Physics=PHYS_Rotating
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=0.540000
      Rotation=(Roll=20000)
      DrawType=DT_Mesh
      Style=STY_Translucent
      Texture=Texture'TeamInsta.Skins.beamskin4'
      Mesh=LodMesh'Botpack.SShockbm'
      TeamSkins(0)=Texture'TeamInsta.Skins.beamskin0'
      TeamSkins(1)=Texture'TeamInsta.Skins.beamskin1'
      TeamSkins(2)=Texture'TeamInsta.Skins.beamskin2'
      TeamSkins(3)=Texture'TeamInsta.Skins.beamskin3'
      TeamSkins(4)=Texture'TeamInsta.Skins.beamskin4'
      MultiSkinSlot=0
      DrawScale=0.440000
      bUnlit=True
      bParticles=True
      bFixedRotationDir=True
      RotationRate=(Roll=1000000)
      DesiredRotation=(Roll=20000)
      tigEffectSound=None
      AmbientSound=Sound'TeamInsta.Arghg.tigShockBeamLoop'
      SoundRadius=32
      SoundVolume=25
      SoundPitch=40
}
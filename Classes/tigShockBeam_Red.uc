//=============================================================================
// SuperShockBeam.
//=============================================================================
class tigShockBeam_Red extends tigEffect;

var vector MoveAmount;
var int NumPuffs;

replication
{
    // Things the server should send to the client.
    unreliable if( Role==ROLE_Authority )
        MoveAmount, NumPuffs;
}

simulated function Tick( float DeltaTime )
{
    if ( Level.NetMode  != NM_DedicatedServer )
    {
        ScaleGlow = (Lifespan/Default.Lifespan)*1.0;
        AmbientGlow = ScaleGlow * 210;
    }
}


simulated function PostBeginPlay()
{
    if ( Level.NetMode != NM_DedicatedServer )
        SetTimer(0.05, false);
}

simulated function Timer()
{
    local tigShockBeam_Red r;

    if (NumPuffs>0)
    {
        r = Spawn(class,,,Location+MoveAmount);
        r.RemoteRole = ROLE_None;
        r.NumPuffs = NumPuffs -1;
        r.MoveAmount = MoveAmount;
    }
}

defaultproperties
{
      MoveAmount=(X=0.000000,Y=0.000000,Z=0.000000)
      NumPuffs=0
      Physics=PHYS_Rotating
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=0.270000
      Rotation=(Roll=20000)
      DrawType=DT_Mesh
      Style=STY_Translucent
      Texture=Texture'TeamInsta.Skins.beamskin0'
      Mesh=LodMesh'Botpack.SShockbm'
      DrawScale=0.440000
      bUnlit=True
      bParticles=True
      bFixedRotationDir=True
      RotationRate=(Roll=1000000)
      DesiredRotation=(Roll=20000)
}

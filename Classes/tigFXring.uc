//=============================================================================
// tigFXring.uc
//=============================================================================
class tigFXring extends tigEffect;

var bool bExtraEffectsSpawned;
var class<tigEffect> ExtraClass;

simulated function Tick( float DeltaTime )
{
    if ( Level.NetMode != NM_DedicatedServer && !bExtraEffectsSpawned )
        SpawnExtraEffects();

    Super.Tick(DeltaTime);
}


simulated function PostBeginPlay()
{
    if ( Level.NetMode != NM_DedicatedServer )
    {
        PlayAnim( 'Explo', 0.35, 0.0 );
        SpawnEffects();
    }
    if ( Instigator != None )
        MakeNoise(0.5);

    Super.PostBeginPlay();
}

simulated function SpawnEffects()
{
    Spawn(class'shockexplo');
}

simulated function SpawnExtraEffects()
{
    local tigEffect a;

    bExtraEffectsSpawned = true;
    if (ExtraClass != None)
    {
        a = Spawn(ExtraClass);
        if (a != None)
        {
            a.RemoteRole = ROLE_None;
            a.SetTeam(MyTeam);
        }
    }

    Spawn(class'EnergyImpact');
}

defaultproperties
{
      bFadeScaleGlow=True
      bExtraEffectsSpawned=True
      ExtraClass=Class'TeamInsta.tigHitWall'
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=0.800000
      AnimSequence="Explo"
      DrawType=DT_Mesh
      Style=STY_Translucent
      Skin=Texture'TeamInsta.Skins.tringsk0'
      Mesh=LodMesh'Botpack.UTRingex'

      MultiSkinSlot=0
      TeamSkins(0)=Texture'TeamInsta.Skins.tringsk0'
      TeamSkins(1)=Texture'TeamInsta.Skins.tringsk1'
      TeamSkins(2)=Texture'TeamInsta.Skins.tringsk2'
      TeamSkins(3)=Texture'TeamInsta.Skins.tringsk3'
      TeamSkins(4)=Texture'TeamInsta.Skins.tringsk4'
      DrawScale=0.700000
      ScaleGlow=0.700000
      AmbientGlow=255
      bUnlit=True
      tigEffectSound=Sound'TeamInsta.Arghg.tigEnemySplat'
}

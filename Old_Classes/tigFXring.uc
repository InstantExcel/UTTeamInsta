//=============================================================================
// ut_SuperRing.
//=============================================================================
class tigFXring extends tigEffect;


var bool bExtraEffectsSpawned;
var class<Effects> ExtraClass;

simulated function Tick( float DeltaTime )
{
    if ( Level.NetMode != NM_DedicatedServer )
    {
        if ( !bExtraEffectsSpawned )
            SpawnExtraEffects();
        ScaleGlow = (Lifespan/Default.Lifespan)*0.7;
        AmbientGlow = ScaleGlow * 255;
    }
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

 if (tigEffectSound != None)
            {
                PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
            }
            else
            {
                // Fallback in case defaultproperty failed to bind
                tigEffectSound = Sound(DynamicLoadObject("TeamInsta.Arghg.tigBleepsLonger", class'Sound'));
                if (tigEffectSound != None)
                    PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
            }

}

simulated function SpawnEffects()
{
     Spawn(class'shockexplo');
}

simulated function SpawnExtraEffects()
{
    local Actor a;

    bExtraEffectsSpawned = true;
    a = Spawn(ExtraClass);
    a.RemoteRole = ROLE_None;

    Spawn(class'EnergyImpact');
}

defaultproperties
{
      bExtraEffectsSpawned=True
      ExtraClass=Class'TeamInsta.tigHitWall_Red'
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=0.800000
      AnimSequence="Explo"
      DrawType=DT_Mesh
      Style=STY_None
      Skin=Texture'TeamInsta.Skins.tringsk0'
      Mesh=LodMesh'Botpack.UTsRingex'
      MultiSkinSlot=0;
        TeamSkins(0)=Texture'TeamInsta.Skins.tringsk0'
        TeamSkins(1)=Texture'TeamInsta.Skins.tringsk1'
        TeamSkins(2)=Texture'TeamInsta.Skins.tringsk2'
        TeamSkins(3)=Texture'TeamInsta.Skins.tringsk3'
        TeamSkins(4)=Texture'TeamInsta.Skins.tringsk4'  
      DrawScale=0.700000
      ScaleGlow=1.100000
      AmbientGlow=255
      bUnlit=True
      tigEffectSound=Sound'TeamInsta.Arghg.tigEnemySplat'

}

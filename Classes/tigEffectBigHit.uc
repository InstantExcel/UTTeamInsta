//=============================================================================
// :: Big Hit ??
//=============================================================================
class tigEffectBigHit expands tigEffect;

var() texture TeamSkins[5];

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
    Style=STY_Translucent
    MyTeam=0
    MultiSkinSlot=0
    TeamSkins(0)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.RedShield'
    TeamSkins(1)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.BlueShield'
    TeamSkins(2)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.GreenShield'
    TeamSkins(3)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.N_SHIELD'
    DrawScale=0.75
    DrawType=DT_Mesh
    Mesh=tigSplosm
    LifeSpan=2
    bNetTemporary=True
    RemoteRole=ROLE_SimulatedProxy
    tigEffectSound=Sound'TeamInsta.Arghg.BigSplosm'
}

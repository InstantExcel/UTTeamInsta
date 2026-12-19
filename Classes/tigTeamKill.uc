//=============================================================================
// tigTeamKill.uc
//=============================================================================
class tigTeamKill extends tigEffect;

simulated event Tick(float DeltaTime)
{
    local float TimeAlpha;

    if( Level.NetMode != NM_DedicatedServer && Mesh != None )
    {
        TimeAlpha = FClamp(LifeSpan / default.LifeSpan, 0, 1);
        Fatness = float(default.Fatness) * (TimeAlpha ** TimeCurve);
    }

    Super.Tick(DeltaTime);
}

simulated function PostBeginPlay()
{
    if (Owner != None)
    {
        Mesh = Owner.Mesh;
        AnimSequence = Owner.AnimSequence;
        AnimFrame = Owner.AnimFrame;
        DrawScale = Owner.DrawScale;
        AnimRate = 0;
        TweenRate = 0;
        LightSaturation = 192;
        default.DrawScale = Owner.DrawScale;
        Lifespan = default.Lifespan;
    }

    Super.PostBeginPlay();
}

defaultproperties
{
      MyTeam=0
      bFadeScaleGlow=True
      bFadeDrawScale=True
      TimeCurve=4.000000
      TeamSkins(0)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.RedShield'
      TeamSkins(1)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.BlueShield'
      TeamSkins(2)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.GreenShield'
      TeamSkins(3)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.N_SHIELD'
      Mesh=None
      bClientAnim=True
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=5.500000
      DrawType=DT_Mesh
      Style=STY_Translucent
      Texture=FireTexture'UnrealShare.Belt_fx.ShieldBelt.BlueShield'
      Fatness=255
      bUnlit=True
      bMeshEnviroMap=True
      ScaleGlow=4
      EffectSoundVolume=6.000000
      EffectSoundRadius=4000.000000
      tigEffectSound=Sound'TeamInsta.Arghg.TeamFFHit'
}

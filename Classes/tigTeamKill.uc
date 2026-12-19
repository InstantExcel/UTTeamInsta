//=============================================================================
// Scaling fx
//=============================================================================
class tigTeamKill extends tigEffect;

var() float TimeCurve;

simulated event Tick(float DeltaTime)
{
    local float TimeAlpha;

    if( Level.NetMode != NM_DedicatedServer )
    {
        if( Mesh != None )
        {
            TimeAlpha = FClamp(LifeSpan / default.LifeSpan, 0, 1);
            DrawScale = default.DrawScale * (TimeAlpha ** TimeCurve);
            Fatness = float(default.Fatness) * (TimeAlpha ** TimeCurve);
            ScaleGlow = default.ScaleGlow * (TimeAlpha ** TimeCurve);
        }
    }
}

simulated function PostBeginPlay()
{
    Super(Projectile).PostBeginPlay();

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

    if (tigEffectSound != None)
    {
        PlaySound(tigEffectSound, SLOT_None, 6.0,, 4000.0);
    }
}

defaultproperties
{
      MyTeam=0
      TeamSkins(0)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.RedShield'
      TeamSkins(1)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.BlueShield'
      TeamSkins(2)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.GreenShield'
      TeamSkins(3)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.N_SHIELD'
      Mesh=None
      TimeCurve=4.000000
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
      tigEffectSound=Sound'TeamInsta.Arghg.TeamFFHit'
}

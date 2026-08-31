// ============================================================================
//  tigHUDMutator.uc ::
// ============================================================================
class tigHUDMutator extends Mutator;

var PlayerPawn PlayerOwner;

var tigCorona MyCorona;
var float LastRender;

simulated event PostBeginPlay()
{
    MyCorona = Spawn(class'tigCorona',self);

    Super.PostBeginPlay();
}

simulated event Destroyed()
{
    if( MyCorona != None )
        MyCorona.Destroy();

    Super.Destroyed();
}

simulated event PostRender( Canvas C )
{
    PlayerOwner = C.Viewport.Actor;

    if( PlayerOwner != None
    &&  class'tigCoronaEffect'.default.NextCorona != None )
    {
        DrawCoronas(C);
    }

    if( NextMutator != None )
    {
        NextMutator.PostRender(C);
    }

    LastRender = Level.TimeSeconds;
}

simulated final function DrawCoronas( Canvas C )
{
    local tigCoronaEffect E;
    local float TimeAlpha, Dist, DistAlpha;
    local vector CamLoc;
    local rotator CamRot;
    local Actor CamActor;
    local float DeltaTime;

    DeltaTime = Level.TimeSeconds - LastRender;
    PlayerOwner.PlayerCalcView(CamActor,CamLoc,CamRot);

    for( E=class'tigCoronaEffect'.default.NextCorona; E!=None; E=E.NextCorona )
    {
        // init
        ++E.CoronaFrame;
        E.DrawScale = E.default.DrawScale;

        // Coronas fade in and out when obstructed by level geometry
        if( FastTrace(E.Location,CamLoc) )
        {
            // Fade in
            // If visible in first frame, instant full brightness
            if( E.CoronaFrame > 1 )
                E.ScaleGlow = FMin(1,E.ScaleGlow+E.default.ScaleGlow*DeltaTime*E.CoronaFadeSpeed);
            else
                E.ScaleGlow = E.default.ScaleGlow;
        }
        else
        {
            // Fade out
            E.ScaleGlow = FMax(0,E.ScaleGlow-E.default.ScaleGlow*DeltaTime*E.CoronaFadeSpeed);
        }

        if( E.ScaleGlow < 0.001 )
            continue;

        // Coronas with Lifespan get smaller over time
        if( E.bCoronaLifeSpan && E.default.LifeSpan > 0 )
        {
            TimeAlpha = FClamp(E.LifeSpan / E.default.LifeSpan, 0, 1);
            E.DrawScale *= TimeAlpha ** E.CoronaTimeCurve;
        }

        // Coronas look bigger from distance
        Dist = VSize(E.Location-CamLoc);
        DistAlpha = Dist / 1000;
        DistAlpha = FClamp(DistAlpha,E.CoronaMinScale,E.CoronaMaxScale);
        E.DrawScale *= DistAlpha;

        if( E.DrawScale < 0.001 )
            continue;

        MyCorona.SetLocation( E.Location );
        MyCorona.Texture = E.Skin;
        MyCorona.DrawScale = E.DrawScale;
        MyCorona.ScaleGlow = E.ScaleGlow;

        C.DrawActor(MyCorona,false,true);
    }
}

defaultproperties
{
      PlayerOwner=None
      MyCorona=None
      LastRender=0.000000
}

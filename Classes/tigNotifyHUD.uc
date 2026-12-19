// ============================================================================
//  tigNotifyHUD.uc ::
// ============================================================================
class tigNotifyHUD extends SpawnNotify;

simulated event Actor SpawnNotification( Actor A )
{
    if( HUD(A).HUDMutator == none )
    {
        HUD(A).HUDMutator = spawn(class'tigHUDMutator',A);
    }
    else
    {
        HUD(A).HUDMutator.AddMutator(spawn(class'tigHUDMutator',A));
    }

    return A;
}

defaultproperties
{
      ActorClass=Class'Engine.HUD'
}

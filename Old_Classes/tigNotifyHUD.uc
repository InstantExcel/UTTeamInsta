// ============================================================================
//  tigNotifyHUD.uc ::
// ============================================================================
class tigNotifyHUD extends SpawnNotify;

simulated event Actor SpawnNotification( Actor A )
{
    if( HUD(A).HUDMutator == none )
    {
        // If there aren't any HUDMutators attached to the HUD, attach
        // your mutator.
        HUD(A).HUDMutator = spawn(class'tigHUDMutator',A);
    }
    else
    {
        // If there is a HUDMutator attached to the HUD already, call
        // AddMutator on that hud, passing it a newly spawned mutator
        // of your own. Note that the AddMutator function will
        // automatically seek the end of the mutator chain. (If the
        // one you try to add yourself to has a NextMutator, the
        // function call is passed to that mutator.)
        HUD(A).HUDMutator.AddMutator(spawn(class'tigHUDMutator',A));
    }

    // Have to return the original actor (the HUD). If we had
    // completely replaced it we would return the replacement.
    return A;
}

defaultproperties
{
      ActorClass=Class'Engine.HUD'
}

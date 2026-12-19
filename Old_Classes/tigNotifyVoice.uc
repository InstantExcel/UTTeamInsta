// ============================================================================
//  tigNotifyVoice.uc ::
// ============================================================================
class tigNotifyVoice extends SpawnNotify;

simulated event Actor SpawnNotification( Actor A )
{
    local tigVoiceProxy VoiceProxy;

    if( ChallengeVoicePack(A) != None && tigVoiceProxy(A) == None && A.Owner != None )
    {
        VoiceProxy = A.Owner.Spawn(class'tigVoiceProxy',A.Owner);
        if( VoiceProxy != None )
            return VoiceProxy.KidnapVoice(ChallengeVoicePack(A));
    }

    return A;
}

defaultproperties
{
      ActorClass=Class'Botpack.ChallengeVoicePack'
}

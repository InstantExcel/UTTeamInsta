// ============================================================================
//  tigVoiceProxy.uc :: HACK HACK HACK HACKETY HACKING HACK....
// ============================================================================
class tigVoiceProxy extends ChallengeVoicePack;

var ChallengeVoicePack Voice;
var() float RemoteSoundRadius;
var bool bTaunt;


event Destroyed()
{
    if( Voice != None )
        Voice.Destroy();
    Super.Destroyed();
}

function VoicePack KidnapVoice( ChallengeVoicePack V )
{
    Voice = V;
    return self;
}

function UpdateProxy()
{
    // if real voice self-destructed, do the same
    if( Voice == None || Voice.bDeleteMe )
    {
        Destroy();
        return;
    }

    // Mimic real timer
    SetTimer( Voice.TimerRate, Voice.bTimerLoop );

    // Then kill it
    Voice.SetTimer(0,false);
}

function VerifyProxy()
{
    // Voice must exist
    if( Voice == None || Voice.bDeleteMe )
    {
        Warn( "VOICEPACK MISSING !!!" );
        return;
    }

    // Voice must not have modified timer
    if( Voice.TimerCounter != 0 || Voice.TimerRate != 0 || Voice.bTimerLoop )
    {
        Warn( "VOICEPACK TIMER CORRUPTED !!!" );
    }
}

function ClientInitialize(PlayerReplicationInfo Sender, PlayerReplicationInfo Recipient, name messagetype, byte messageIndex)
{
    Log( "ClientInitialize" @GON(Owner) @GON(Sender) @GON(Recipient) @messagetype @messageIndex, name );
    VerifyProxy();

    if( messagetype == 'TAUNT' || messagetype == 'AUTOTAUNT' )
        bTaunt = True;

    Voice.ClientInitialize(Sender, Recipient, messagetype, messageIndex);
    UpdateProxy();
}

function PlayerSpeech(int Type, int Index, int Callsign)
{
    Log( "PlayerSpeech" @GON(Owner) @Type @Index @Callsign, name );
    VerifyProxy();
    Voice.PlayerSpeech(Type,Index,Callsign);
    UpdateProxy();
}

function Timer()
{
    local name MessageType;
    local int i;
    local string S;
    local Pawn PawnSender;

    /*for( i=0; i<8; ++i )
    {
        if( Voice.Phrase[i] != None )
            S = S @Voice.Phrase[i].name;
        else
            S = S @i;
    }

    Log( "Timer" @GON(Owner) @Voice.bDelayedResponse @Voice.DelayedSender @S @bTaunt, name );*/

    if ( Voice.bDelayedResponse )
    {
        Voice.bDelayedResponse = false;
        if( Owner.IsA('PlayerPawn') )
        {
            if( PlayerPawn(Owner).GameReplicationInfo.bTeamGame
                 && (PlayerPawn(Owner).PlayerReplicationInfo.Team == Voice.DelayedSender.Team) )
                MessageType = 'TeamSay';
            else
                MessageType = 'Say';
            PlayerPawn(Owner).TeamMessage(Voice.DelayedSender, Voice.DelayedResponse, MessageType, false);
        }
    }
    if ( Voice.Phrase[Voice.PhraseNum] != None )
    {
        if ( Owner.IsA('PlayerPawn') && !PlayerPawn(Owner).bNoVoices
            && (Level.TimeSeconds - PlayerPawn(Owner).LastPlaySound > 2)  )
        {

            // SW: own voices play locally
            if( PlayerPawn(Owner).PlayerReplicationInfo == Voice.DelayedSender || !bTaunt )
            {
                if ( (PlayerPawn(Owner).ViewTarget != None) && !PlayerPawn(Owner).ViewTarget.IsA('Carcass') )
                {
                    PlayerPawn(Owner).ViewTarget.PlaySound(Voice.Phrase[Voice.PhraseNum], SLOT_Interface, 16.0);
                    PlayerPawn(Owner).ViewTarget.PlaySound(Voice.Phrase[Voice.PhraseNum], SLOT_Misc, 16.0);
                }
                else
                {
                    PlayerPawn(Owner).PlaySound(Voice.Phrase[Voice.PhraseNum], SLOT_Interface, 16.0);
                    PlayerPawn(Owner).PlaySound(Voice.Phrase[Voice.PhraseNum], SLOT_Misc, 16.0);
                }
            }
            else
            {
                if( Voice.DelayedSender != None && Voice.DelayedSender.Owner != None )
                    PawnSender = Pawn(Voice.DelayedSender.Owner);

                if( PawnSender != None )
                {
                    //Log( "PawnSender" @GON(PawnSender) @Vsize(PawnSender.Location-Owner.Location) );
                    PawnSender.PlaySound(Voice.Phrase[Voice.PhraseNum], SLOT_Interface, 1.0,, RemoteSoundRadius);
                    PawnSender.PlaySound(Voice.Phrase[Voice.PhraseNum], SLOT_Misc, 1.0,, RemoteSoundRadius);
                }
            }
        }
        if ( Voice.PhraseTime[Voice.PhraseNum] == 0 )
            Voice.Destroy();
        else
        {
            SetTimer(Voice.PhraseTime[Voice.PhraseNum], false);
            Voice.PhraseNum++;
        }
    }
    else
        Voice.Destroy();
}

simulated final static operator(112) string # ( coerce string A, coerce string B )
{
    return A @"[" $B $"]";
}

simulated final static function name GON( Object O )
{
    if( O != None ) return O.Name;
    else            return 'None';
}

simulated final static function string GPT( Object A, string S )
{
    return A.GetPropertyText(S);
}

defaultproperties
{
      Voice=None
      RemoteSoundRadius=1500.000000
      bTaunt=False
}

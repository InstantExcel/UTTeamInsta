class BuggieStartEmptyServer expands Mutator;

var int count;

function PostBeginPlay() {
    SetTimer(1, true);
}

function Timer() {
    local PlayerPawn PP, Spec;
    local int StartCount;
        
    foreach AllActors(class'PlayerPawn', PP)
        if (PP.Player == None)
            continue;
        else if (Spectator(PP) != None)
            Spec = PP;
        else
            break;
    if (PP == None)
        count++;
    else
        count = 0;
    if (Spec == None)
        StartCount = 60;
    else
        StartCount = 180;
    if (count > StartCount)
        StartGame();
}

function StartGame() {
    if (!DeathMatchPlus(level.game).bGameEnded && DeathMatchPlus(level.game).bRequireReady && DeathMatchPlus(level.game).CountDown > 0) {
        DeathMatchPlus(level.game).CountDown = 0;
        DeathMatchPlus(level.game).bRequireReady = false;
        DeathMatchPlus(level.game).startMatch();
    }
    SetTimer(0, false);
}
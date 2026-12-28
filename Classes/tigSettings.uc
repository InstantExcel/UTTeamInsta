//=============================================================================
// tigSettings.uc
// Stores user-configurable FX toggles in System\TeamInsta.ini
//=============================================================================
class tigSettings extends Object
    config(TeamInsta);

var globalconfig bool bFullBlast;             // True = all FX everywhere; False = lightning only on pawn hits


defaultproperties
{
    bFullBlast=True

}
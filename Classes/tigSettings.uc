//=============================================================================
// tigSettings.uc
// Stores user-configurable FX toggles in System\TeamInsta.ini
//=============================================================================
class tigSettings extends Object
    config(TeamInsta);

var globalconfig bool bFullBlast;             // True = all FX everywhere; False = lightning only on pawn hits
var globalconfig bool bHideDefaultCrosshair;          /// :: remove the default crosshair by default. . 
var globalconfig bool bAnimateCrosshair;               /// :: choose if to allow the animation circle when over valid target///  

defaultproperties
{
    bFullBlast=True
    bHideDefaultCrosshair=True
    bAnimateCrosshair=True
}
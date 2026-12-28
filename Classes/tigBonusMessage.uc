// ============================================================================
//  tigBonusMessage.uc ::
// ============================================================================
class tigBonusMessage extends LocalMessagePlus;

var(Messages) localized string Strings[8];
var(Messages) color Colors[8];
var(Messages) Sound Sounds[8];

static function float GetOffset(int Switch, float YL, float ClipY )
{
    return (Default.YPos/768.0) * ClipY + YL;
}

static function int GetFontSize( int Switch )
{
    if ( Switch == 1 )
        return Default.FontSize;
    else
        return 2;
}

static function color GetColor(
    optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1,
    optional PlayerReplicationInfo RelatedPRI_2
    )
{
    return Default.Colors[Switch];
}

static function string GetString(
    optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1,
    optional PlayerReplicationInfo RelatedPRI_2,
    optional Object OptionalObject
    )
{
    return Default.Strings[Switch];
}

static simulated function ClientReceive(
    PlayerPawn P,
    optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1,
    optional PlayerReplicationInfo RelatedPRI_2,
    optional Object OptionalObject
    )
{
    Super.ClientReceive(P, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);

    if( default.Sounds[Switch] != None )
        P.ClientPlaySound(default.Sounds[Switch],, true);
}

defaultproperties
{
      Strings(0)="TAILGATER!"
      Strings(1)="POINT BLANK!!"
      Strings(2)="LONG SHOT!!!"
      Strings(3)="SKEET SHOT!"
      Strings(4)="DEATH FROM ABOVE!!!"
      Strings(5)="WEASELMAXXING!!!"
      Strings(6)="DEATH FROM BELOW!!!"
      Strings(7)="SIDESWIPE!!!"
      Colors(0)=(R=127,G=0,B=255,A=0)
      Colors(1)=(R=255,G=0,B=0,A=0)
      Colors(2)=(R=255,G=192,B=0,A=0)
      Colors(3)=(R=0,G=127,B=255,A=0)
      Colors(4)=(R=150,G=127,B=55,A=0)
      Colors(5)=(R=150,G=127,B=55,A=0)
      Colors(6)=(R=2,G=255,B=100,A=10)
      Colors(7)=(R=2,G=155,B=155,A=0)
      Sounds(0)=Sound'Botpack.CTF.CaptureSound'
      Sounds(1)=Sound'Botpack.CTF.CaptureSound'
      Sounds(2)=Sound'Botpack.CTF.CaptureSound'
      Sounds(3)=Sound'Botpack.CTF.CaptureSound'
      Sounds(4)=Sound'Botpack.CTF.CaptureSound'
      Sounds(5)=Sound'Botpack.CTF.CaptureSound'
      Sounds(6)=Sound'Botpack.CTF.CaptureSound'
      Sounds(7)=Sound'Botpack.CTF.CaptureSound'
      FontSize=1
      bIsSpecial=True
      bIsUnique=True
      bFadeMessage=True
      YPos=196.000000
      bCenter=True
}

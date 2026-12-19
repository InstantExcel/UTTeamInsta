//=============================================================================
// LongBeam.
//=============================================================================
class tigBeamLong expands tigShockBeam;

function SetTeam(byte NewTeam)
{
    if ( NewTeam >= 0 && NewTeam < 4 )
        MyTeam = NewTeam;
    else
        MyTeam = 4;

    Texture = TeamSkins[MyTeam];
    Skin = TeamSkins[MyTeam];
    MultiSkins[0] = TeamSkins[MyTeam];
}

defaultproperties
{
    MoveAmount=(X=0.000000,Y=0.000000,Z=0.000000)
    NumPuffs=0
    DrawType=DT_Mesh
    Mesh=Mesh'TigBeamLong'
    DrawScale=12.6
    Style=STY_Translucent
    bUnlit=True
    bNetTemporary=True
    RemoteRole=ROLE_SimulatedProxy
    MyTeam=0
    Skin=Texture'TeamInsta.Skins.beambolt_00'
    MultiSkins(0)=Texture'TeamInsta.Skins.beambolt_00'
    TeamSkins(0)=Texture'TeamInsta.Skins.beambolt_00'
    TeamSkins(1)=Texture'TeamInsta.Skins.beambolt_01'
    TeamSkins(2)=Texture'TeamInsta.Skins.beambolt_02'
    TeamSkins(3)=Texture'TeamInsta.Skins.beambolt_03'
    TeamSkins(4)=Texture'TeamInsta.Skins.beambolt_04'
    bParticles=False
    Physics=PHYS_Rotating
    bFixedRotationDir=True
    RotationRate=(Roll=1000000)
    DesiredRotation=(Roll=20000)
}

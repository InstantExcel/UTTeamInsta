//=============================================================================
// InstaZapBeam.
//=============================================================================
class InstaZapBeam expands Projectile;

#exec MESH IMPORT MESH=ZapBeam ANIVFILE=Models\InstaZapBeam_a.3d DATAFILE=Models\InstaZapBeam_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=ZapBeam X=0 Y=0 Z=0 YAW=64 PITCH=0 ROLL=0


#exec MESH SEQUENCE MESH=ZapBeam SEQ=Still         STARTFRAME=0 NUMFRAMES=1 RATE=24
#exec MESH SEQUENCE MESH=ZapBeam SEQ=Shoot         STARTFRAME=0 NUMFRAMES=25 RATE=24
#exec MESH SEQUENCE MESH=ZapBeam SEQ=Looping       STARTFRAME=26 NUMFRAMES=13 RATE=24


#exec MESHMAP NEW MESHMAP=ZapBeam MESH=ZapBeam
#exec MESHMAP SCALE MESHMAP=ZapBeam X=0.1 Y=0.1 Z=0.2



var float InitialLifeSpan;
var float MaxDrawScale;
var Texture WeaponSkins[5];

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    
    // Set initial movement if spawned as a projectile
    Velocity = Speed * Vector(Rotation);
    PlayAnim('Shoot', 0.6);
    // Set team texture based on Instigator or Owner
    SetTeamSkin();
}

simulated function SetTeamSkin()
{
    local Pawn P;

    // Check Instigator first, then fallback to Owner
    if (Instigator != None)
        P = Instigator;
    else if (Pawn(Owner) != None)
        P = Pawn(Owner);

    if (P != None && P.PlayerReplicationInfo != None)
    {
        if (P.PlayerReplicationInfo.Team <4 )
        {
         Skin =WeaponSkins[P.PlayerReplicationInfo.Team];
        }
        else
        {
            
            Skin =     WeaponSkins[4];
        }
    }
}

simulated function Tick(float DeltaTime)
{
    // Smoothly scale scale/translucency over the 2-second lifespan
    if (LifeSpan > 0.0)
    {
        ScaleGlow = LifeSpan / InitialLifeSpan;
    }
        
}

simulated function AnimEnd()
{
    // Check if the animation that just finished was 'Shoot'
    if (AnimSequence == 'Shoot')
    {
        LoopAnim('Looping', 0.2);
    }
}

defaultproperties
{
    DrawType=DT_Mesh
    Mesh=ZapBeam
    Style=STY_Translucent
    bUnlit=True
    Skin=Texture'TeamInsta.Skins.glbskn_4'

    {
      WeaponSkins(0)=Texture'TeamInsta.Skins.glbskn_0'
      WeaponSkins(1)=Texture'TeamInsta.Skins.glbskn_1'
      WeaponSkins(2)=Texture'TeamInsta.Skins.glbskn_2'
      WeaponSkins(3)=Texture'TeamInsta.Skins.glbskn_3'
      WeaponSkins(4)=Texture'TeamInsta.Skins.glbskn_4' 

    // Projectile Movement Properties
    Speed=23400.000000
    MaxSpeed=2400.000000
    
    DrawScale = 50;
    MaxDrawScale=15;
    // Lifetime & Fade
    LifeSpan=2.000000
    InitialLifeSpan=2.000000
    ScaleGlow=1.000000
    
    // Network Replication Settings
    bNetTemporary=True
    bGameRelevant=True
    RemoteRole=ROLE_SimulatedProxy
}



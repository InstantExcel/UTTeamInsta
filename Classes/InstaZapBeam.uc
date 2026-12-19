//=============================================================================
// InstaZapBeam.
//=============================================================================
class InstaZapBeam expands Projectile;

var float InitialLifeSpan;
var float MaxDrawScale;
var tigEffect MyImpactFX;

var byte MyTeam;
var texture TeamSkins[5];
var sound tigEffectSound;
var int MultiSkinSlot;

function SetTeam(byte NewTeam)
{
    MyTeam = class'tigEffect'.static.ClampTeam(NewTeam);
    Texture = TeamSkins[MyTeam];
    Skin = TeamSkins[MyTeam];
    MultiSkins[MultiSkinSlot] = TeamSkins[MyTeam];
}

function SetSpeedPCT (float MySpeedPCT)
{
    local float Multiplier;
    Multiplier = MySpeedPCT / 100.0000;
    Velocity = Normal(Velocity) * MaxSpeed * Multiplier;
    SoundPitch = 64 + (32.000 * (MySpeedPCT - 100.00) / 100.000);
}

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();

    Velocity = (Speed + (Frand() * 400)) * Vector(Rotation);
    PlayAnim('Shoot', 0.6);



}

simulated function Tick(float DeltaTime)
{
    if (LifeSpan > 0.0)
    {
        ScaleGlow = LifeSpan / InitialLifeSpan;
    }

            // In InstaZapBeam.uc PostBeginPlay():
    if (Level.NetMode != NM_DedicatedServer)
        SetTimer(0.05, true); // adjust interval for denser/sparser snow trail

    // Add this function to InstaZapBeam.uc:
    simulated function Timer()
    {
        local tigRicoTrail T;

        T = Spawn(class'tigRicoTrail',,, Location);
        if (T != None)
            T.SetTeam(MyTeam);
    }

}

simulated function AnimEnd()
{
    if (AnimSequence == 'Shoot')
    {
        LoopAnim('Looping', 0.2);
    }
}

simulated function HitWall(vector HitNormal, actor Wall)
{
    MyImpactFX = Spawn(Class'tigSmallRicoHit',,, Location, Rotation);

    if (MyImpactFX != None)
    {
        MyImpactFX.SetTeam(MyTeam);
    }

    Destroy();
}

defaultproperties
{
    Physics=PHYS_Projectile
    bFixedRotationDir=True
    RotationRate=(Roll=75400)
    MyTeam=4
    MultiSkinSlot=0
    DrawType=DT_Mesh
    Mesh=RicoChett
    Style=STY_Translucent
    bUnlit=True
    Skin=Texture'TeamInsta.Skins.tringsk4'
    TeamSkins(0)=Texture'TeamInsta.Skins.tringsk0'
    TeamSkins(1)=Texture'TeamInsta.Skins.tringsk1'
    TeamSkins(2)=Texture'TeamInsta.Skins.tringsk2'
    TeamSkins(3)=Texture'TeamInsta.Skins.tringsk3'
    TeamSkins(4)=Texture'TeamInsta.Skins.tringsk4'
    Speed=2400.000000
    MaxSpeed=2400.000000
    DrawScale=2
    LifeSpan=2.000000
    InitialLifeSpan=1.000000
    ScaleGlow=1.000000
    bNetTemporary=True
    bGameRelevant=False
    RemoteRole=ROLE_SimulatedProxy
    AmbientSound=Sound'TeamInsta.Arghg.tigblipsloop'
    SoundRadius=48
    SoundVolume=180
    SoundPitch=64
}

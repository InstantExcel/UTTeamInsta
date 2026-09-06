//=============================================================================
// TigSplodBlob.
//=============================================================================
class TigSplodBlob expands InstaZapBeam;

#exec MESH IMPORT MESH=Blobber ANIVFILE=Models\TigSplodBlob_a.3d DATAFILE=Models\TigSplodBlob_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=Blobber X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0

#exec MESH SEQUENCE MESH=Blobber SEQ=Still    STARTFRAME=0 NUMFRAMES=1 RATE=24
#exec MESH SEQUENCE MESH=Blobber SEQ=Kersplode    STARTFRAME=0 NUMFRAMES=40 RATE=24

#exec MESHMAP NEW MESHMAP=Blobber MESH=Blobber
#exec MESHMAP SCALE MESHMAP=Blobber X=0.1 Y=0.1 Z=0.2

var sound BigSplodSound;



simulated function PostBeginPlay()
{
    Super(Projectile).PostBeginPlay();
    
    PlayAnim('Kersplode', 1.2);
    SetTeamSkin();

    
    if (BigSplodSound != None)
            {
                PlaySound(BigSplodSound, SLOT_None, 4.0,, 2000.0);
            }
            else
            {
                // Fallback in case defaultproperty failed to bind
                BigSplodSound = Sound(DynamicLoadObject("TeamInsta.Arghg.tigMedHit", class'Sound'));
                if (BigSplodSound != None)
                    PlaySound(BigSplodSound, SLOT_None, 4.0,, 2000.0);
            }
    

 }





simulated function AnimEnd()
{

        Destroy();

}
defaultproperties
{
    DrawType=DT_Mesh
    Mesh=Blobber
    Style=STY_Translucent
    bUnlit=True
    Speed=0.000000
    MaxSpeed=0.000000
    DrawScale=40
    LifeSpan=4.000000
    InitialLifeSpan=2.800000
    ScaleGlow=1.000000
    bNetTemporary=True
    bGameRelevant=True
    RemoteRole=ROLE_SimulatedProxy
    BigSplodSound='TeamInsta.Arghg.tigMedHit'
}



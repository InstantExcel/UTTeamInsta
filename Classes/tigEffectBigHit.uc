//=============================================================================
// 
// :: Big Hit ?? 
//
//=============================================================================
class tigEffectBigHit expands tigEffect;

#exec MESH IMPORT MESH=tigSplosm ANIVFILE=Models\InstaSplosm_a.3d DATAFILE=Models\InstaSplosm_d.3d X=0 Y=0 Z=0 LODSTYLE=10 LODFRAME=0 
#exec MESH ORIGIN MESH=tigSplosm X=0 Y=0 Z=0 YAW=-64 PITCH=0 ROLL=0


#exec MESH SEQUENCE MESH=tigSplosm SEQ=Big    STARTFRAME=0 NUMFRAMES=1 RATE=24
#exec MESH SEQUENCE MESH=tigSplosm SEQ=Splosm    STARTFRAME=1 NUMFRAMES=24 RATE=24

#exec MESHMAP NEW MESHMAP=tigSplosm MESH=tigSplosm
#exec MESHMAP SCALE MESHMAP=tigSplosm X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=BlueShield.png FILE=Textures\BlueShield.PCX GROUP=Skins FLAGS=2
#exec MESHMAP SETTEXTURE MESHMAP=tigSplosm NUM=0 TEXTURE=BlueShield.png


 var() texture TeamSkins[5] ;


 simulated function PostBeginPlay()

 {
 
 Super.PostBeginPlay();

    PlayAnim('Splosm', 1.0);


    if (tigEffectSound != None)
            {
                PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
            }
            else
            {
                // Fallback in case defaultproperty failed to bind
                tigEffectSound = Sound(DynamicLoadObject("TeamInsta.Arghg.BigSplosm", class'Sound'));
                if (tigEffectSound != None)
                    PlaySound(tigEffectSound, SLOT_None, 4.0,, 2000.0);
            }
    

 }


simulated function Tick( float DeltaTime )
{
	if ( Level.NetMode != NM_DedicatedServer )
	{
		ScaleGlow = (Lifespan/Default.Lifespan)*1.2;
		AmbientGlow = ScaleGlow * 210;
	}
}


simulated event AnimEnd()
{

Destroy();

}

defaultproperties
{

    
    Style=STY_Translucent
    MyTeam=0;
    MultiSkinSlot=0
    TeamSkins(0)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.RedShield'
    TeamSkins(1)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.BlueShield'
    TeamSkins(2)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.GreenShield'
    TeamSkins(3)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.N_SHIELD'
    DrawScale=0.75
    DrawType=DT_Mesh
    Mesh=tigSplosm
	LifeSpan=2;
    bNetTemporary=True
    RemoteRole=ROLE_SimulatedProxy
    tigEffectSound=Sound'TeamInsta.Arghg.BigSplosm'
}
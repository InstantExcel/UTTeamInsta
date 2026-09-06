//=============================================================================
//Scaling fx
//=============================================================================
class tigTeamKill extends tigEffect;

#exec MESH IMPORT MESH=jtglobu ANIVFILE=MODELS\jtglobu_a.3d DATAFILE=MODELS\jtglobu_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=jtglobu X=0 Y=0 Z=0

#exec MESH SEQUENCE MESH=jtglobu SEQ=All STARTFRAME=0 NUMFRAMES=53
//#exec MESH SEQUENCE MESH=jtglobu SEQ=??? STARTFRAME=0 NUMFRAMES=53

#exec MESHMAP NEW MESHMAP=jtglobu MESH=jtglobu
#exec MESHMAP SCALE MESHMAP=jtglobu X=0.1 Y=0.1 Z=0.2

#exec TEXTURE IMPORT NAME=glbskn_0 FILE=Textures\glbskn_0.bmp GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=glbskn_1 FILE=Textures\glbskn_1.bmp GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=glbskn_2 FILE=Textures\glbskn_2.bmp GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=glbskn_3 FILE=Textures\glbskn_3.bmp GROUP=Skins FLAGS=2
#exec TEXTURE IMPORT NAME=glbskn_4 FILE=Textures\glbskn_4.bmp GROUP=Skins FLAGS=2

#exec MESHMAP SETTEXTURE MESHMAP=jtglobu NUM=0 TEXTURE=glbskn_0
#exec MESHMAP SETTEXTURE MESHMAP=jtglobu NUM=1 TEXTURE=glbskn_0


 var byte MyTeam ;
 var() texture TeamSkins[5] ;
 var sound BigSplodSound;

var() float TimeCurve;


simulated event Tick(float DeltaTime)
{
    local float TimeAlpha;

    


    if( Level.NetMode != NM_DedicatedServer )
    {
        if( Mesh != None )
        {
            TimeAlpha = FClamp(LifeSpan / default.LifeSpan, 0, 1);
            DrawScale = default.DrawScale * (TimeAlpha ** TimeCurve);
            Fatness = float(default.Fatness) * (TimeAlpha ** TimeCurve);
            ScaleGlow = default.ScaleGlow * (TimeAlpha ** TimeCurve);
        }
        else if( Owner != None )
        {
            Mesh = Owner.Mesh;
            AnimSequence = Owner.AnimSequence;
            AnimFrame = Owner.AnimFrame;
            AnimRate = 0;
            TweenRate = 0;
            LightSaturation = 192;
            default.DrawScale = Owner.DrawScale;
            Lifespan = default.Lifespan;
        }
    }
}

function SetTeam(byte NewTeam)
{

    

    if ( NewTeam >=0  &&  NewTeam  <4  )        
    {
    MyTeam = NewTeam;
    }
    else
    {
    MyTeam=0;
    }

    Texture= TeamSkins[MyTeam];
    Skin= TeamSkins[MyTeam];
    MultiSkins[0]= TeamSkins[MyTeam];

}

simulated function PostBeginPlay()
{
    Super(Projectile).PostBeginPlay();


    
    if (BigSplodSound != None)
            {
                PlaySound(BigSplodSound, SLOT_None, 6.0,, 2000.0);
            }
            else
            {
                // Fallback in case defaultproperty failed to bind
                BigSplodSound = Sound(DynamicLoadObject("TeamInsta.Arghg.TeamFFHit", class'Sound'));
                if (BigSplodSound != None)
                    PlaySound(BigSplodSound, SLOT_None, 6.0,, 4000.0);
            }

            if (PlayerPawn(Owner) != None)
                {
                    // Plays directly through client headphones/speakers with zero spatial distance drop-off
                    PlayerPawn(Owner).ClientPlaySound(BigSplodSound);
                }
    

 }



defaultproperties
{

      MyTeam=0;
      TeamSkins(0)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.RedShield'
      TeamSkins(1)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.BlueShield'
      TeamSkins(2)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.GreenShield'
      TeamSkins(3)=FireTexture'UnrealShare.Belt_fx.ShieldBelt.N_SHIELD'
      TimeCurve=4.000000
      bClientAnim=True
      RemoteRole=ROLE_SimulatedProxy
      LifeSpan=5.500000
      DrawType=DT_Mesh
      Style=STY_Translucent
      Texture=FireTexture'UnrealShare.Belt_fx.ShieldBelt.BlueShield'
      Fatness=255
      bUnlit=True
      bMeshEnviroMap=True
      ScaleGlow=4
      BigSplodSound=Sound'TeamInsta.Arghg.TeamFFHit'
}

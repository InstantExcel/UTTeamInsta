// ============================================================================
// Team Instagib Effect Base Class 
// :: Default methods & properties  ( set team / get team  / team skins ) 
// ============================================================================


class tigEffect extends Effects
    abstract;



 var byte MyTeam ;            // :: Team Number reference ::
 var() texture TeamSkins[5] ; // :: TeamSkins Placeholders :: 
 var sound tigEffectSound;    // :: Generic Instant Effect Sound ( Play at Source )  :: 
 var int MultiSkinSlot;   // :: Flag for Multiskin textures to flip or not.

 simulated function PostBeginPlay()
{
    AutoSetTeam();
}


function SetTeam(byte NewTeam)
{

    

    if ( NewTeam >=0  &&  NewTeam  <4  )        
    {
    MyTeam = NewTeam;
    }
    else
    {
    MyTeam=4;
    }

    Texture= TeamSkins[MyTeam];
    Skin= TeamSkins[MyTeam];
    MultiSkins[MultiSkinSlot]= TeamSkins[MyTeam];

}

function AutoSetTeam()
{
    MyTeam=4;

    if (Instigator != None && Instigator.PlayerReplicationInfo != None)
    {
        MyTeam = Instigator.PlayerReplicationInfo.Team;
    }
}

defaultproperties
{
    MyTeam=4
    MultiSkinSlot=0
    TeamSkins(0)=Texture'TeamInsta.Skins.gnskn2t_0'
    TeamSkins(1)=Texture'TeamInsta.Skins.gnskn2t_1'
    TeamSkins(2)=Texture'TeamInsta.Skins.gnskn2t_2'
    TeamSkins(3)=Texture'TeamInsta.Skins.gnskn2t_3'
    TeamSkins(4)=Texture'TeamInsta.Skins.gnskn2' 
    tigEffectSound=Sound'TeamInsta.Arghg.BigSplosm'
}

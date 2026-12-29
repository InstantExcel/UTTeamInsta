//=============================================================================
// tigWeapon.
//=============================================================================
class tigWeapon extends SuperShockRifle config(user);

var config bool bPerfectAim;

var byte MyTeam;
var Sound BigSplodSound;
var Sound TigShootSound;
var Sound FriendlyFireSound;
var Sound tigSmallHit;
var Sound tigMedHit;
var Sound tigRicochet;

var Texture WeaponSkins[5];
var tigFXring MyRingFx;
var tigTeamKill TeamKillMesh;
var tigNoGoreKill ShadowMesh;
var tigNoGoreKillParticle ShadowMeshPtl;
var tigEffect SplodBlobFx;
var tigEffect AirHitFX;


var texture CrosshairFrames[6];
var float CrosshairFrame;      // Current frame (0.0 = locked, 5.0 = unlocked)
var float LastCrosshairTime;   // Used to compute DeltaTime in PostRender
var float CrosshairAnimSpeed;  // Frames per second
var int UTDefaultCrosshairIndex;
var bool bHasSavedCrosshair;


simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    
    log ("aaa " @ class'tigSettings'.default.bFullBlast)  ;
}

simulated function UpdateTeamSkins()
{
    local byte NewTeam;

    NewTeam = GetOwnerTeam();
    if (NewTeam != MyTeam)
    {
        MyTeam = NewTeam;
        MultiSkins[1] = WeaponSkins[MyTeam];
        MultiSkins[2] = WeaponSkins[MyTeam];
    }
}

simulated function HideHUDCrosshair()
{
    local PlayerPawn PP;

    if (!class'tigSettings'.default.bHideDefaultCrosshair)
        return;

    PP = PlayerPawn(Owner);
    if (PP != None && PP.myHUD != None && !bHasSavedCrosshair)
    {
        UTDefaultCrosshairIndex = PP.myHUD.Crosshair;
        bHasSavedCrosshair = True;
        PP.myHUD.Crosshair = 99; // Out of range so ChallengeHUD draws nothing
    }
}

simulated function RestoreHUDCrosshair()
{
    local PlayerPawn PP;

    if (!bHasSavedCrosshair)
        return;

    PP = PlayerPawn(Owner);
    if (PP != None && PP.myHUD != None)
        PP.myHUD.Crosshair = UTDefaultCrosshairIndex;

    bHasSavedCrosshair = False;
}

function BringUp()
{
    Super.BringUp();
    HideHUDCrosshair();
}

function bool PutDown()
{
    RestoreHUDCrosshair();
    return Super.PutDown();
}

simulated function Destroyed()
{
    RestoreHUDCrosshair();
    Super.Destroyed();
}


// :::::::::::::::::::::::::::::::::::::


function GiveTo(Pawn Other)
{
    Super.GiveTo(Other);
    UpdateTeamSkins();
}

simulated function Tick(float DeltaTime)
{
    Super.Tick(DeltaTime);
    if (Owner != None && Level.NetMode != NM_DedicatedServer)
        UpdateTeamSkins();
}

simulated function byte GetOwnerTeam()
{
    local Pawn P;

    P = Pawn(Owner);
    if (P != None && P.PlayerReplicationInfo != None)
    {
        if (Level.Game != None && Level.Game.bTeamGame)
        {
            if (P.PlayerReplicationInfo.Team <= 3)
                return P.PlayerReplicationInfo.Team;
        }
    }

    return 4;
}

function TraceFire( float Accuracy )
{
    local vector HitLocation, HitNormal, StartTrace, EndTrace, X, Y, Z;
    local actor Other;
    local Pawn PawnOwner;

    PawnOwner = Pawn(Owner);
    Owner.MakeNoise(PawnOwner.SoundDampening);
    GetAxes(PawnOwner.ViewRotation, X, Y, Z);

    MyTeam = GetOwnerTeam();

    StartTrace = PawnOwner.Location + PawnOwner.Eyeheight * vect(0,0,1);

    if ( bPerfectAim && PawnOwner.IsA('PlayerPawn') )
    {
        X = vector(PawnOwner.ViewRotation);
    }
    else
    {
        X = vector(PawnOwner.AdjustAim(1000000, StartTrace, 2*AimError, False, False));
    }

    EndTrace = StartTrace + (10000 * X);
    Other = PawnOwner.TraceShot(HitLocation, HitNormal, EndTrace, StartTrace);
    ProcessTraceHit(Other, HitLocation, HitNormal, X, Y, Z);
}

//=============================================================================
// Helpers
//=============================================================================
function bool TryPainZoneSelfImmolate(Pawn Killer)
{
    local ZoneInfo KillerZone;
    local tigSpiralStormFX StormFX;
    local rotator UpRot;
    local TigSpiralLarge SpiralL;
    local TigSpiralSmall SpiralS;


    if (Killer == None || Killer.Region.Zone == None)
        return False;

    KillerZone = Killer.Region.Zone;
    if (!KillerZone.bPainZone || KillerZone.DamagePerSec <= 0)
        return False;

    if (Vector(Killer.ViewRotation).Z >= -0.3)
        return False;

    StormFX = Spawn(class'tigSpiralStormFX', Killer,, Killer.Location, Killer.Rotation);
    if (StormFX != None)
        StormFX.InitSpiral(MyTeam);

    Killer.SetPhysics(PHYS_Falling);
    Killer.Velocity = vect(0,0,1500);
    Killer.TakeDamage(4000, Killer, Killer.Location, vect(0,0,2000), 'RedeemerDeath');
    Killer.SpawnGibbedCarcass();
    Killer.SpawnGibbedCarcass();
    Killer.SpawnGibbedCarcass();
    Killer.PlaySound(BigSplodSound, SLOT_None, 4.0,, 1200.0);
    // Point camera straight down into the spiral
    Killer.ViewRotation.Pitch = -16384;
    if (PlayerPawn(Killer) != None)
        PlayerPawn(Killer).ClientSetRotation(Killer.ViewRotation);

    UpRot.Pitch = 16384; // Straight up
    UpRot.Yaw   = Rand(65536);
    UpRot.Roll  = 0;

    SpiralL = Spawn(class'TigSpiralLarge', Killer,, Killer.Location, UpRot);
    if (SpiralL != None)
    {
        SpiralL.DrawScale = 4.0 + FRand() * 2.0;
        SpiralL.LifeSpan  = 2.0;
        SpiralL.SetTeam(MyTeam);
    }

    SpiralS = Spawn(class'TigSpiralSmall', Killer,, Killer.Location, UpRot);
    if (SpiralS != None)
    {
        SpiralS.DrawScale = 10.0 + FRand() * 4.0;
        SpiralS.LifeSpan  = 2.5;
        SpiralS.SetTeam(MyTeam);
    }

    return True;
}

function SpawnWallHitFX(Pawn Killer, vector HitLocation, vector HitNormal, vector X, float HitAngle)
{
    local tigWallBlob Blob;
    local tigEffect WallFx;
    local rotator HitRot, BlobRot, BaseRot, SpreadRot;
    local vector ReflectVector, SpawnLoc;
    local int i;
    local tigPlasmaLightFX LightningFX;

    HitRot = rotator(HitNormal);
    SpawnLoc = HitLocation + HitNormal * 4.0;

    // 1. Bursting masked wall blobs
    for (i = 0; i < 2 + Rand(3); i++)
    {
        BlobRot = HitRot;
        BlobRot.Pitch += Rand(7281) - 3640; // +/- 20 degrees
        BlobRot.Yaw   += Rand(7281) - 3640;

        Blob = Spawn(class'tigWallBlob',,, SpawnLoc, BlobRot);
        if (Blob != None)
            Blob.SetTeam(MyTeam);
    }

    // 2. Wall scorch decal (clients only)
    if (Level.NetMode != NM_DedicatedServer)
        Spawn(class'tigWallMark',,, HitLocation, HitRot);

    // 3. Splod / splat / corona glow
    SplodBlobFx = Spawn(class'TigSplodBlob', Killer,, HitLocation, HitRot);
    if (SplodBlobFx != None)
    {
        SplodBlobFx.SetTeam(MyTeam);
        SplodBlobFx.DrawScale = 0.99;
    }

    WallFx = Spawn(class'TeamInsta.tigHitWall',,, HitLocation + HitNormal * 0.125, HitRot);
    if (WallFx != None)
        WallFx.SetTeam(MyTeam);

    // Wall / BSP hit lightning (only in Full Blast mode)
    if (class'tigSettings'.default.bFullBlast)
    {
        // 4. Dendritic lightning burst erupting outward from the BSP surface
        SpawnBSPLightningArc(SpawnLoc, HitNormal, MyTeam);
    }


}

function SpawnAmbientBeams(vector StartTrace, vector HitLocation)
{
    local vector BeamDir;
    local float BeamLen, Dist;
    local tigAmbientBeam AmbBeam;

    if (Level.NetMode == NM_DedicatedServer)
        return;

    BeamDir = Normal(HitLocation - StartTrace);
    BeamLen = VSize(HitLocation - StartTrace);

    for (Dist = 0.0; Dist <= BeamLen; Dist += 1024.0)
    {
        AmbBeam = Spawn(class'tigAmbientBeam',,, StartTrace + BeamDir * Dist, rotator(BeamDir));
        if (AmbBeam != None)
            AmbBeam.SetTeam(MyTeam);
    }
}


// ::: BEEEEEEEEEEEEEEEMS


function SpawnBSPLightningArc(vector SpawnLoc, vector HitNormal, byte TeamNum)
{
    local tigPlasmaLightFX FX;
    local vector RayDir, EndLoc, ArcHitLoc, ArcHitNorm;
    local Actor HitActor;
    local int i, Attempt, NumArcs;
    local bool bFoundTarget;

    NumArcs = 3 + Rand(3); // 3 to 5 seeking arcs per wall hit

    for (i = 0; i < NumArcs; i++)
    {
        bFoundTarget = False;

        // Try up to 10 random rays to find an adjacent wall, floor, or ceiling
        for (Attempt = 0; Attempt < 10; Attempt++)
        {
            // Slight bias away from the surface so rays reach across to adjacent BSP faces
            RayDir = Normal(VRand() + HitNormal * (FRand() * 0.6 - 0.2));
            EndLoc = SpawnLoc + RayDir * 512.0;

            HitActor = Trace(ArcHitLoc, ArcHitNorm, EndLoc, SpawnLoc, False);
            if (HitActor == Level && VSize(ArcHitLoc - SpawnLoc) >= 48.0)
            {
                bFoundTarget = True;
                break;
            }
        }

        FX = Spawn(class'tigPlasmaLightFX',,, SpawnLoc, rotator(HitNormal));
        if (FX != None)
        {
            // 2x larger scale & reach for wall hits
            FX.MaxTreeRadius = 512.0;
            FX.InitialLength = 96.0;

            if (bFoundTarget)
                FX.InitLightningToTarget(TeamNum, ArcHitLoc);
            else
                FX.InitLightning(TeamNum, HitNormal);
        }
    }
}

// 
// :: Chechk for near miss, and make a noise near the victim to warn them! :D 
// 


function CheckNearMiss(vector BeamStart, vector BeamEnd, Actor DirectHit)
{
    local Pawn P;
    local vector BeamDir, ToPawn, ClosestPt;
    local float BeamLen, Proj, Dist;

    BeamDir = BeamEnd - BeamStart;
    BeamLen = VSize(BeamDir);
    if (BeamLen < 1.0)
        return;

    BeamDir = BeamDir / BeamLen;

    for (P = Level.PawnList; P != None; P = P.NextPawn)
    {
        // Skip shooter, direct victim, dead/spectating pawns, and bots if desired
        if (P == None || P == Instigator || P == DirectHit || P.Health <= 0)
            continue;

        if (!P.IsA('PlayerPawn'))
            continue;

        // Project pawn position onto the beam line segment
        ToPawn = P.Location - BeamStart;
        Proj = ToPawn dot BeamDir;

        // Ignore pawns behind the muzzle or past the wall/hit point
        if (Proj <= 0.0 || Proj >= BeamLen)
            continue;

        ClosestPt = BeamStart + BeamDir * Proj;
        Dist = VSize(P.Location - ClosestPt);

        if (Dist <= 256.0)
        {
            Spawn(class'tigNearMissNoise', P,, ClosestPt, rotator(BeamDir));
        }
    }
}

//=============================================================================
// Main Hit Handler
//=============================================================================
function ProcessTraceHit(Actor Other, Vector HitLocation, Vector HitNormal, Vector X, Vector Y, Vector Z)
{
    local Vector StartTrace;
    local Pawn Killer, Victim;
    local byte OtherTeam;
    local float HitAngle;
    local tigPlasmaOrb Orb;
    local tigOneShotSound bigSound;
    local TigSpiralVictimHit VictimSpiral;

    Killer = Pawn(Owner);
    Victim = Pawn(Other);
    StartTrace = Owner.Location + CalcDrawOffset() + (FireOffset.X + 20) * X + FireOffset.Y * Y + FireOffset.Z * Z;
    CheckNearMiss(StartTrace, HitLocation, Other);
    HitAngle = X Dot HitNormal;

    // Early exit: pain-zone self-immolation
    if (TryPainZoneSelfImmolate(Killer))
        return;

    if (Other == None)
    {
        HitNormal = -X;
        HitLocation = Owner.Location + X * 10000.0;
    }
    else if (!Other.bIsPawn)
    {

        SpawnWallHitFX(Killer, HitLocation, HitNormal, X, HitAngle);
    }

    // Beam visuals & ambient beam audio
    // :: NO VIsUALS :: 
    SpawnEffect(HitLocation, StartTrace);
    SpawnAmbientBeams(StartTrace, HitLocation);


    // Pawn-specific FX
    if (Victim != None)
    {

        //:: GIBS MOAR GIBSSS 
        SpawnGibLine(Victim, HitLocation, X, 8);

        // :: Spinny Spiral  :::: 
        //::: Make it follow beam direction ::
        VictimSpiral = Spawn(class'TigSpiralVictimHit',,, Victim.Location, rotator(X));

        if (VictimSpiral != None)
        {
            VictimSpiral.SetTeam(MyTeam);
        }


        // :: Spawn Ball ligthning ::
        Orb = Spawn(class'tigPlasmaOrb',,, Victim.Location, Victim.Rotation);
        if (Orb != None)
            Orb.InitOrb(Victim.Velocity, X, MyTeam);

        MyRingFx = Spawn(class'tigFXring',,, HitLocation + HitNormal * 2, rotator(HitNormal));

                // :: Sound stuff ::
        // :: Sound stuff ::
        bigSound = Spawn(class'tigOneShotSound',,, Victim.Location, Victim.Rotation);
        if (bigSound != None)
        {
            bigSound.PlaySound(Sound'TeamInsta.Arghg.tigRailgunFire', SLOT_None, 4.0, True, 3000.0, 1.0);
            bigSound.SetTeam(MyTeam);
        }


        if (MyRingFx != None)
            MyRingFx.SetTeam(MyTeam);

        // Friendly fire silhouette
        if (Level.Game != None && Level.Game.bTeamGame
            && Killer != None && Killer.PlayerReplicationInfo != None && Victim.PlayerReplicationInfo != None)
        {
            OtherTeam = Victim.PlayerReplicationInfo.Team;
            if (MyTeam == OtherTeam && MyTeam <= 3)
            {
                TeamKillMesh = Spawn(class'tigTeamKill', Victim,, Victim.Location, Victim.Rotation);
                if (TeamKillMesh != None)
                    TeamKillMesh.SetTeam(MyTeam);
            }
        }

        // Dendritic lightning burst on kill (4 to 7 arcs in random directions)
        SpawnKillLightningBurst(HitLocation, MyTeam);

    }

    if (Other != None && Other != self && Other != Owner)
        Other.TakeDamage(HitDamage, Killer, HitLocation, 60000.0 * X, MyDamageType);
}

function SpawnEffect(vector HitLocation, vector SmokeLocation)
{
    local tigShockBeam Smoke;
    local Vector DVector, SpawnLoc;
    local int NumPoints;
    local rotator SmokeRotation;
    local float TargetDistance, RequiredScale;
    local tigBeamLong LongBeam;
    local TigBeamSpiralMini MiniSpiral;

    MyTeam = GetOwnerTeam();

    DVector = HitLocation - SmokeLocation;
    TargetDistance = VSize(DVector);

    if (TargetDistance < 1.0)
        return;


    if (TargetDistance > 2048.0)
    {
        MiniSpiral = Spawn(class'TigBeamSpiralMini',,, SmokeLocation, SmokeRotation);
        if (MiniSpiral != None)
            MiniSpiral.InitBeamSpiral(SmokeLocation, HitLocation, MyTeam);
    }

    SmokeRotation = rotator(DVector);

    NumPoints = TargetDistance / 135.0;
    if (NumPoints >= 1)
    {
        SmokeRotation.Roll = Rand(65535);
        Smoke = Spawn(class'tigShockBeam',,, SmokeLocation, SmokeRotation);
        Smoke.SetTeam(MyTeam);
        if (Smoke != None)
        {
            Smoke.MoveAmount = DVector / NumPoints;
            Smoke.NumPuffs = NumPoints - 1;
        }
    }

    RequiredScale = (TargetDistance / 256.0) * 1.26;
    SpawnLoc = SmokeLocation + (Normal(DVector) * (TargetDistance * 0.5));

    LongBeam = Spawn(class'tigBeamLong',,, SpawnLoc, SmokeRotation);

    if (LongBeam != None)
    {
        LongBeam.DrawScale = RequiredScale;
        LongBeam.SetTeam(MyTeam);
    }
}

function BecomePickup()
{
    Super.BecomePickup();
    Mesh = PickupViewMesh;
}



// :; MOAR CHUNKS PLZ :::

function SpawnGibLine(Pawn Victim, vector HitLocation, vector BeamDir, int NumGibs)
{
    local Carcass C;
    local vector Dir;
    local int Count;

    if (Victim == None)
        return;

    Dir = Normal(BeamDir);

    // Spawn the victim's own gibbed carcass (auto-matches Cow, Male, Female, Xan, Warboss, etc.)
    Victim.SpawnGibbedCarcass();

    // Find the freshly spawned carcass/chunks right at the victim and launch them down the beam
    Count = 0;
    foreach RadiusActors(class'Carcass', C, 128.0, Victim.Location)
    {
        if (C == None)
            continue;

        // Ignore carcasses already flying fast from an earlier shot
        if (VSize(C.Velocity) > 1500.0)
            continue;

        C.SetPhysics(PHYS_Falling);
        C.Velocity = Dir * (2000.0 + FRand() * 400.0) + VRand() * 140.0;
        C.RotationRate = RotRand(True);
        C.bFixedRotationDir = True;
        C.LifeSpan = 4.0 + FRand() * 2.0;

        Count++;
        if (Count >= NumGibs)
            break;
    }
}


// :: MOOOOOARRRR LIGHTNINGGNGNGNG


function SpawnKillLightningBurst(vector Origin, byte TeamNum)
{
    local tigPlasmaLightFX FX;
    local vector RayDir, EndLoc, ArcHitLoc, ArcHitNorm;
    local Actor HitActor;
    local int i, NumArcs;

    NumArcs = 4 + Rand(4); // 4 to 7 dendrites

    for (i = 0; i < NumArcs; i++)
    {
        RayDir = VRand();
        EndLoc = Origin + RayDir * 240.0;

        FX = Spawn(class'tigPlasmaLightFX',,, Origin, rotator(RayDir));
        if (FX != None)
        {
            // If a random ray hits nearby BSP, snap the arc to that wall/floor; otherwise free random walk
            HitActor = Trace(ArcHitLoc, ArcHitNorm, EndLoc, Origin, False);
            if (HitActor == Level && VSize(ArcHitLoc - Origin) >= 24.0)
                FX.InitLightningToTarget(TeamNum, ArcHitLoc);
            else
                FX.InitLightning(TeamNum, RayDir);
        }
    }
}

simulated function PostRender(Canvas C)
{
    local float XScale, Size, DeltaTime;
    local vector StartTrace, EndTrace, HitLoc, HitNorm;
    local Actor HitActor;
    local bool bOverTarget;
    local Pawn P, OwnerPawn;
    local int FrameIdx;
    local texture DrawTex;
    local bool crosshair_animate_on_target;
    local bool crosshair_userdefault_crosshair;
    
    crosshair_userdefault_crosshair=!class'tigSettings'.default.bHideDefaultCrosshair;
    
    crosshair_animate_on_target= class'tigSettings'.default.bAnimateCrosshair;
   
    // :: THEY DO WANT THE DEFAULT ONE:: :
    if (!crosshair_userdefault_crosshair)
    {
        HideHUDCrosshair();
    }
    else if (crosshair_userdefault_crosshair)
    {
    // :: Don't Draw the fancy one... :p  
        RestoreHUDCrosshair();
       return;
    }

    
    Super.PostRender(C);

    // Compute elapsed time since last frame
    if (LastCrosshairTime <= 0.0 || Level.TimeSeconds < LastCrosshairTime)
        DeltaTime = 0.016;
    else
        DeltaTime = FClamp(Level.TimeSeconds - LastCrosshairTime, 0.0, 0.1);
    LastCrosshairTime = Level.TimeSeconds;

    OwnerPawn = Pawn(Owner);
    if (OwnerPawn != None)
    {
        StartTrace = OwnerPawn.Location ;
        EndTrace   = StartTrace + vector(OwnerPawn.ViewRotation) * 10000.0;
        HitActor   = OwnerPawn.Trace(HitLoc, HitNorm, EndTrace, StartTrace, True);

        P = Pawn(HitActor);
        if (P != None && P != OwnerPawn && P.Health > 0)
        {
            if (OwnerPawn.PlayerReplicationInfo == None ||
                P.PlayerReplicationInfo == None ||
                P.PlayerReplicationInfo.Team != OwnerPawn.PlayerReplicationInfo.Team)
            {
                bOverTarget = True;
            }
        }
    }

    // Animate toward 0 (locked) when over target, or toward 5 (unlocked) when not
    if (bOverTarget)
        CrosshairFrame = FMax(0.0, CrosshairFrame - (CrosshairAnimSpeed * DeltaTime));
    else
        CrosshairFrame = FMin(5.0, CrosshairFrame + (CrosshairAnimSpeed * DeltaTime));

    FrameIdx = Clamp(int(CrosshairFrame + 0.5), 0, 5);

    if (crosshair_animate_on_target)
    {
        DrawTex = CrosshairFrames[FrameIdx];
    }
    else 
    {
        DrawTex = CrosshairFrames[5];
    }
    
    if (DrawTex == None)
        return;

    XScale = FMax(1.0, C.ClipX / 640.0);
    Size   = 32.0 * XScale;

    C.Style = ERenderStyle.STY_Masked;
    C.bNoSmooth = True;
    C.DrawColor.R = 255;
    C.DrawColor.G = 255;
    C.DrawColor.B = 255;
    C.SetPos((C.ClipX - Size) * 0.5, (C.ClipY - Size) * 0.5);
    C.DrawTile(DrawTex, Size, Size, 0, 0, DrawTex.USize, DrawTex.VSize);
    C.Style = ERenderStyle.STY_Normal;
}


defaultproperties
{
      WeaponSkins(0)=Texture'TeamInsta.Skins.octgun_glass_n00'
      WeaponSkins(1)=Texture'TeamInsta.Skins.octgun_glass_n01'
      WeaponSkins(2)=Texture'TeamInsta.Skins.octgun_glass_n02'
      WeaponSkins(3)=Texture'TeamInsta.Skins.octgun_glass_n03'
      WeaponSkins(4)=Texture'TeamInsta.Skins.octgun_glass_n04'
      MultiSkins(0)=Texture'TeamInsta.Skins.GunSknDecMetal'
      MultiSkins(1)=Texture'TeamInsta.Skins.octgun_glass_n04'
      MultiSkins(2)=Texture'TeamInsta.Skins.octgun_glass_n04'
      MyTeam=4
      Mesh=LodMesh'TeamInsta.TIGnPlayerNewDec'
      WeaponFireOffset=(X=0,Y=0,Z=5)
      PlayerViewMesh=LodMesh'TeamInsta.TIGnPlayerNewDec'
      PlayerViewOffset=(X=2,Y=-7,Z=-10)
      PlayerViewScale=0.5
      PickupViewMesh=LodMesh'TeamInsta.jrmgunOctthd'
      PickupViewScale=1
      ThirdPersonMesh=LodMesh'TeamInsta.jrmgunOctthd'
      ThirdPersonScale=1
      StatusIcon=Texture'TeamInsta.Skins.teamesricon'
      BigSplodSound=Sound'TeamInsta.Arghg.BigSplosm'
      TigShootSound=Sound'TeamInsta.Arghg.TigShootFx'
      FireSound=Sound'TeamInsta.Arghg.TigShootFx'
      SelectSound=Sound'TeamInsta.Arghg.tigSelectSound'
      FriendlyFireSound=Sound'TeamInsta.Arghg.TeamFFHit'
      tigMedHit=Sound'TeamInsta.Arghg.tigMedHit'
      tigSmallHit=Sound'TeamInsta.Arghg.tigSmallHit'
      tigRicochet=Sound'TeamInsta.Arghg.tigRicochet'
      CrosshairFrames(0)=Texture'TeamInsta.Skins.tigCrosshair00'
      CrosshairFrames(1)=Texture'TeamInsta.Skins.tigCrosshair01'
      CrosshairFrames(2)=Texture'TeamInsta.Skins.tigCrosshair02'
      CrosshairFrames(3)=Texture'TeamInsta.Skins.tigCrosshair03'
      CrosshairFrames(4)=Texture'TeamInsta.Skins.tigCrosshair04'
      CrosshairFrames(5)=Texture'TeamInsta.Skins.tigCrosshair05'
      CrosshairFrame=5.000000
      CrosshairAnimSpeed=96.000000
}
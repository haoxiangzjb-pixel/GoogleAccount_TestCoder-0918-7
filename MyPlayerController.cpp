// Copyright [Year] [Your Name]. All Rights Reserved.

#include "MyPlayerController.h"
#include "Engine/World.h" // For GetWorld()

// Necessary header for Unreal Engine input macros
#include "GameFramework/InputSettings.h" 

// Sets default values
AMyPlayerController::AMyPlayerController()
{
 	// Set this pawn to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
 PrimaryActorTick.bCanEverTick = true;

}

// Called when the game starts or when spawned
void AMyPlayerController::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void AMyPlayerController::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Called to bind functionality to input
void AMyPlayerController::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Bind "Move Forward" action
	PlayerInputComponent->BindAxis("MoveForward", this, &AMyPlayerController::MoveForward);

	// Bind "Move Right" action
	PlayerInputComponent->BindAxis("MoveRight", this, &AMyPlayerController::MoveRight);

	// Bind "Jump" action (Action, not Axis)
	PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &AMyPlayerController::Jump);

	// Bind "Fire" action
	PlayerInputComponent->BindAction("Fire", IE_Pressed, this, &AMyPlayerController::Fire);

}

// Example function for moving forward/backward
void AMyPlayerController::MoveForward(float Value)
{
	// Add movement logic here
	// e.g., AddMovementInput(GetActorForwardVector(), Value);
}

// Example function for moving right/left
void AMyPlayerController::MoveRight(float Value)
{
	// Add movement logic here
	// e.g., AddMovementInput(GetActorRightVector(), Value);
}

// Example function for jumping
void AMyPlayerController::Jump()
{
	// Add jump logic here
	// e.g., ACharacter* Character = Cast<ACharacter>(GetPawn()); if (Character) { Character->Jump(); }
}

// Example function for firing
void AMyPlayerController::Fire()
{
	// Add fire logic here
	// e.g., if (ensure(WeaponComponent)) { WeaponComponent->Fire(); }
}
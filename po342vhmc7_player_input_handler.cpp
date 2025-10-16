// Fill out your copyright notice in the Description page of Project Settings.

#include "po342vhmc7_player_input_handler.h"
#include "Engine/Engine.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerInput.h"


// Sets default values
Apo342vhmc7_player_input_handler::Apo342vhmc7_player_input_handler()
{
	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void Apo342vhmc7_player_input_handler::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void Apo342vhmc7_player_input_handler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Called to bind functionality to input
void Apo342vhmc7_player_input_handler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);
	
	// Bind movement events
	PlayerInputComponent->BindAxis("MoveForward", this, &Apo342vhmc7_player_input_handler::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &Apo342vhmc7_player_input_handler::MoveRight);

	// Bind action events
	PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &Apo342vhmc7_player_input_handler::StartJump);
	PlayerInputComponent->BindAction("Jump", IE_Released, this, &Apo342vhmc7_player_input_handler::StopJump);
	PlayerInputComponent->BindAction("Fire", IE_Pressed, this, &Apo342vhmc7_player_input_handler::Fire);
}

void Apo342vhmc7_player_input_handler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void Apo342vhmc7_player_input_handler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void Apo342vhmc7_player_input_handler::StartJump()
{
	bPressedJump = true;
}

void Apo342vhmc7_player_input_handler::StopJump()
{
	bPressedJump = false;
}

void Apo342vhmc7_player_input_handler::Fire()
{
	// Implement firing logic here
	GEngine->AddOnScreenDebugMessage(-1, 5.0f, FColor::Red, TEXT("Fired!"));
}
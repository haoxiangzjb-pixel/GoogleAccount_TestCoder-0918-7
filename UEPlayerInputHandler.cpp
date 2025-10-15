// Fill out your copyright notice in the Description page of Project Settings.

#include "UEPlayerInputHandler.h"
#include "Engine/Engine.h"

// Sets default values for this component's properties
UUEPlayerInputHandler::UUEPlayerInputHandler()
{
	// Set this component to be initialized when the game starts, and to be ticked every frame.  You can turn these features
	// off to improve performance if you don't need them.
	PrimaryComponentTick.bCanEverTick = true;

	// ...
}


// Called when the game starts
void UUEPlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();

	// ...
	
}


// Called every frame
void UUEPlayerInputHandler::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// ...
}

void UUEPlayerInputHandler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
    if (!PlayerInputComponent) return;

    // Example: Bind an action
    PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &UUEPlayerInputHandler::Jump);
    PlayerInputComponent->BindAction("Jump", IE_Released, this, &UUEPlayerInputHandler::StopJumping);

    // Example: Bind an axis
    PlayerInputComponent->BindAxis("MoveForward", this, &UUEPlayerInputHandler::MoveForward);
    PlayerInputComponent->BindAxis("Turn", this, &UUEPlayerInputHandler::Turn);
}

void UUEPlayerInputHandler::Jump()
{
    if (GEngine) GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Green, TEXT("Jump Pressed!"));
    // Add jump logic here
}

void UUEPlayerInputHandler::StopJumping()
{
    if (GEngine) GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Red, TEXT("Jump Released!"));
    // Add stop jump logic here
}

void UUEPlayerInputHandler::MoveForward(float Value)
{
    FString Msg = FString::Printf(TEXT("Move Forward: %f"), Value);
    if (GEngine) GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Blue, *Msg);
    // Add movement logic here
}

void UUEPlayerInputHandler::Turn(float Value)
{
    FString Msg = FString::Printf(TEXT("Turn: %f"), Value);
    if (GEngine) GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Yellow, *Msg);
    // Add turning logic here
}
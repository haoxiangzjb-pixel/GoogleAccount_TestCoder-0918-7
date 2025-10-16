// Fill out your copyright notice in the Description page of Project Settings.

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "po342vhmc7_player_input_handler.generated.h"

UCLASS()
class UNREALINPUT_API Apo342vhmc7_player_input_handler : public ACharacter
{
	GENERATED_BODY()

public:
	// Sets default values for this character's properties
	Apo342vhmc7_player_input_handler();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:	
	// Called every frame
	virtual void Tick(float DeltaTime) override;

	// Called to bind functionality to input
	virtual void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent) override;

	// Input functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	void StartJump();
	void StopJump();
	void Fire();

private:
	// Internal state for jump
	uint8 bPressedJump : 1;
};
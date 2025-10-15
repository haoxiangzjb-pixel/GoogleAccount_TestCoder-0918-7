// Copyright [Year] [Your Name]. All Rights Reserved.

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h" // Correct base class for a Player Controller
#include "MyPlayerController.generated.h"

UCLASS()
class AMyPlayerController : public APlayerController // Inherits from APlayerController
{
	GENERATED_BODY()

public:
	// Sets default values for this pawn's properties
	AMyPlayerController();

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
	void Jump();
	void Fire();

};
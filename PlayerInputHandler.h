#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "PlayerInputHandler.generated.h"

UCLASS()
class APlayerInputHandler : public ACharacter
{
	GENERATED_BODY()

public:
	// Sets default values for this character's properties
	APlayerInputHandler();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

	// Input functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	void LookUp(float Value);
	void Turn(float Value);
	void JumpPressed();
	void JumpReleased();

private:
	// Input mapping context
	class UInputMappingContext* InputMappingContext;
	class UInputAction* MoveForwardAction;
	class UInputAction* MoveRightAction;
	class UInputAction* LookUpAction;
	class UInputAction* TurnAction;
	class UInputAction* JumpAction;
};
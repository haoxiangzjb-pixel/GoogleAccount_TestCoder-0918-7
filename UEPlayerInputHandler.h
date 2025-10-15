// Fill out your copyright notice in the Description page of Project Settings.

#pragma once

#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "UEPlayerInputHandler.generated.h"


UCLASS( ClassGroup=(Custom), meta=(BlueprintSpawnableComponent) )
class UNREALINPUT_API UUEPlayerInputHandler : public UActorComponent
{
	GENERATED_BODY()

public:
	// Sets default values for this component's properties
	UUEPlayerInputHandler();

protected:
	// Called when the game starts
	virtual void BeginPlay() override;

public:
	// Called every frame
	virtual void TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction) override;

    // Function to bind input, usually called from the owning Pawn
    UFUNCTION(BlueprintCallable)
    void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent);

    // Example Input Functions
    UFUNCTION(BlueprintCallable)
    void Jump();

    UFUNCTION(BlueprintCallable)
    void StopJumping();

    UFUNCTION(BlueprintCallable)
    void MoveForward(float Value);

    UFUNCTION(BlueprintCallable)
    void Turn(float Value);

};
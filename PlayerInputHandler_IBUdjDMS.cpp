// PlayerInputHandler_IBUdjDMS.cpp
// Unreal Engine C++ class for handling player input

#include "PlayerInputHandler_IBUdjDMS.h"
#include "GameFramework/Pawn.h"
#include "GameFramework/PlayerController.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputMappingContext.h"
#include "Engine/LocalPlayer.h"

APlayerInputHandler_IBUdjDMS::APlayerInputHandler_IBUdjDMS()
{
	PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler_IBUdjDMS::BeginPlay()
{
	Super::BeginPlay();
	
	// Add Input Mapping Context
	if (APlayerController* PlayerController = Cast<APlayerController>(GetOwner()))
	{
		if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(PlayerController->GetLocalPlayer()))
		{
			if (DefaultMappingContext)
			{
				Subsystem->AddMappingContext(DefaultMappingContext, 0);
			}
		}
	}
}

void APlayerInputHandler_IBUdjDMS::SetupInputComponent(UInputComponent* InputComponent)
{
	Super::SetupInputComponent();
	
	if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
	{
		// Bind movement actions
		if (MoveAction)
		{
			EnhancedInputComponent->BindAction(MoveAction, ETriggerEvent::Triggered, this, &APlayerInputHandler_IBUdjDMS::HandleMoveInput);
		}
		
		if (LookAction)
		{
			EnhancedInputComponent->BindAction(LookAction, ETriggerEvent::Triggered, this, &APlayerInputHandler_IBUdjDMS::HandleLookInput);
		}
		
		if (JumpAction)
		{
			EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &APlayerInputHandler_IBUdjDMS::HandleJumpInput);
		}
		
		if (SprintAction)
		{
			EnhancedInputComponent->BindAction(SprintAction, ETriggerEvent::Started, this, &APlayerInputHandler_IBUdjDMS::HandleSprintStart);
			EnhancedInputComponent->BindAction(SprintAction, ETriggerEvent::Completed, this, &APlayerInputHandler_IBUdjDMS::HandleSprintEnd);
		}
	}
}

void APlayerInputHandler_IBUdjDMS::HandleMoveInput(const FInputActionValue& Value)
{
	FVector2D MovementVector = Value.Get<FVector2D>();
	
	if (APawn* ControlledPawn = GetPawn<APawn>())
	{
		FRotator Rotation = ControlledPawn->GetActorRotation();
		Rotation.Pitch = 0.0f;
		Rotation.Roll = 0.0f;
		
		const FVector ForwardDirection = Rotation.Vector();
		const FVector RightDirection = Rotation.GetUnitAxis(EAxis::Y);
		
		ControlledPawn->AddMovementInput(ForwardDirection, MovementVector.Y);
		ControlledPawn->AddMovementInput(RightDirection, MovementVector.X);
	}
}

void APlayerInputHandler_IBUdjDMS::HandleLookInput(const FInputActionValue& Value)
{
	FVector2D LookAxisVector = Value.Get<FVector2D>();
	
	if (APawn* ControlledPawn = GetPawn<APawn>())
	{
		ControlledPawn->AddControllerYawInput(LookAxisVector.X);
		ControlledPawn->AddControllerPitchInput(LookAxisVector.Y);
	}
}

void APlayerInputHandler_IBUdjDMS::HandleJumpInput(const FInputActionValue& Value)
{
	if (APawn* ControlledPawn = GetPawn<APawn>())
	{
		ControlledPawn->Jump();
	}
}

void APlayerInputHandler_IBUdjDMS::HandleSprintStart(const FInputActionValue& Value)
{
	bIsSprinting = true;
	if (APawn* ControlledPawn = GetPawn<APawn>())
	{
		ControlledPawn->GetCharacterMovement()->MaxWalkSpeed = SprintSpeed;
	}
}

void APlayerInputHandler_IBUdjDMS::HandleSprintEnd(const FInputActionValue& Value)
{
	bIsSprinting = false;
	if (APawn* ControlledPawn = GetPawn<APawn>())
	{
		ControlledPawn->GetCharacterMovement()->MaxWalkSpeed = WalkSpeed;
	}
}

void APlayerInputHandler_IBUdjDMS::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
	
	// Additional tick-based input processing can be added here
}

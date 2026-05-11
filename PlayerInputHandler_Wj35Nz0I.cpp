// PlayerInputHandler_Wj35Nz0I.cpp
// Unreal Engine C++ Class for handling player input

#include "PlayerInputHandler_Wj35Nz0I.h"
#include "GameFramework/Character.h"
#include "GameFramework/Controller.h"
#include "GameFramework/SpringArmComponent.h"
#include "Camera/CameraComponent.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputActionValue.h"

APlayerInputHandler_Wj35Nz0I::APlayerInputHandler_Wj35Nz0I()
{
    PrimaryActorTick.bCanEverTick = true;
    
    // Default movement settings
    WalkSpeed = 600.0f;
    SprintSpeed = 1000.0f;
    LookSensitivity = 1.0f;
    bIsSprinting = false;
}

void APlayerInputHandler_Wj35Nz0I::BeginPlay()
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

void APlayerInputHandler_Wj35Nz0I::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

void APlayerInputHandler_Wj35Nz0I::SetupInputComponent(UInputComponent* PlayerInputComponent)
{
    Super::SetupInputComponent();
    
    // Set up action bindings
    if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(PlayerInputComponent))
    {
        // Movement actions
        if (MoveAction)
        {
            EnhancedInputComponent->BindAction(MoveAction, ETriggerEvent::Triggered, this, &APlayerInputHandler_Wj35Nz0I::HandleMoveInput);
        }
        
        // Look actions
        if (LookAction)
        {
            EnhancedInputComponent->BindAction(LookAction, ETriggerEvent::Triggered, this, &APlayerInputHandler_Wj35Nz0I::HandleLookInput);
        }
        
        // Jump action
        if (JumpAction)
        {
            EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &APlayerInputHandler_Wj35Nz0I::HandleJumpInput);
        }
        
        // Sprint action
        if (SprintAction)
        {
            EnhancedInputComponent->BindAction(SprintAction, ETriggerEvent::Started, this, &APlayerInputHandler_Wj35Nz0I::HandleSprintStart);
            EnhancedInputComponent->BindAction(SprintAction, ETriggerEvent::Completed, this, &APlayerInputHandler_Wj35Nz0I::HandleSprintEnd);
        }
    }
}

void APlayerInputHandler_Wj35Nz0I::HandleMoveInput(const FInputActionValue& Value)
{
    FVector2D MovementVector = Value.Get<FVector2D>();
    
    AController* Controller = GetController<AController>();
    if (!Controller) return;
    
    APawn* ControlledPawn = Controller->GetPawn();
    if (!ControlledPawn) return;
    
    FRotator ControlRotation = Controller->GetControlRotation();
    FRotator YawRotation(0, ControlRotation.Yaw, 0);
    
    FVector ForwardDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);
    FVector RightDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);
    
    ControlledPawn->AddMovementInput(ForwardDirection, MovementVector.Y);
    ControlledPawn->AddMovementInput(RightDirection, MovementVector.X);
}

void APlayerInputHandler_Wj35Nz0I::HandleLookInput(const FInputActionValue& Value)
{
    FVector2D LookAxisVector = Value.Get<FVector2D>();
    
    AController* Controller = GetController<AController>();
    if (!Controller) return;
    
    Controller->AddYawInput(LookAxisVector.X * LookSensitivity);
    Controller->AddPitchInput(-LookAxisVector.Y * LookSensitivity);
}

void APlayerInputHandler_Wj35Nz0I::HandleJumpInput(const FInputActionValue& Value)
{
    AController* Controller = GetController<AController>();
    if (!Controller) return;
    
    APawn* ControlledPawn = Controller->GetPawn();
    if (ControlledPawn && ControlledPawn->CanJump())
    {
        ControlledPawn->Jump();
    }
}

void APlayerInputHandler_Wj35Nz0I::HandleSprintStart(const FInputActionValue& Value)
{
    bIsSprinting = true;
    UpdateCharacterSpeed();
}

void APlayerInputHandler_Wj35Nz0I::HandleSprintEnd(const FInputActionValue& Value)
{
    bIsSprinting = false;
    UpdateCharacterSpeed();
}

void APlayerInputHandler_Wj35Nz0I::UpdateCharacterSpeed()
{
    AController* Controller = GetController<AController>();
    if (!Controller) return;
    
    ACharacter* Character = Controller->GetPawn<ACharacter>();
    if (!Character) return;
    
    UCharacterMovementComponent* MovementComponent = Character->GetCharacterMovement();
    if (MovementComponent)
    {
        MovementComponent->MaxWalkSpeed = bIsSprinting ? SprintSpeed : WalkSpeed;
    }
}

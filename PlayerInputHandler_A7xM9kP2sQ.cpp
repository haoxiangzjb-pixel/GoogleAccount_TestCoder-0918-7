// PlayerInputHandler.cpp
// Unreal Engine C++ class for handling player input

#include "CoreMinimal.h"
#include "GameFramework/PlayerInput.h"
#include "PlayerInputHandler.generated.h"

/**
 * UPlayerInputHandler - Handles player input in Unreal Engine
 * 
 * This class provides functionality to bind and manage player input actions
 * and controls for a typical game character.
 */
UCLASS(ClassGroup=(Custom), meta=(BlueprintSpawnableComponent))
class YOURPROJECT_API UPlayerInputHandler : public UObject
{
    GENERATED_BODY()

public:
    UPlayerInputHandler();

protected:
    virtual void BeginPlay() override;
    virtual void EndPlay(const EEndPlayReason::Type EndPlayReason) override;

public:
    /**
     * Bind input actions to the player input component
     */
    UFUNCTION(BlueprintCallable, Category="Input")
    void BindPlayerInput();

    /**
     * Unbind all input actions
     */
    UFUNCTION(BlueprintCallable, Category="Input")
    void UnbindPlayerInput();

    /**
     * Handle move input from player
     * @param Value - The input value (typically -1.0 to 1.0)
     */
    UFUNCTION(BlueprintCallable, Category="Input")
    void HandleMoveInput(float Value);

    /**
     * Handle look input from player
     * @param Value - The input value (typically -1.0 to 1.0)
     */
    UFUNCTION(BlueprintCallable, Category="Input")
    void HandleLookInput(float Value);

    /**
     * Handle jump input
     */
    UFUNCTION(BlueprintCallable, Category="Input")
    void HandleJumpInput();

    /**
     * Handle fire input
     */
    UFUNCTION(BlueprintCallable, Category="Input")
    void HandleFireInput();

    /**
     * Get the current move input value
     */
    UFUNCTION(BlueprintPure, Category="Input")
    float GetMoveInput() const;

    /**
     * Get the current look input value
     */
    UFUNCTION(BlueprintPure, Category="Input")
    float GetLookInput() const;

    /**
     * Check if the player is currently jumping
     */
    UFUNCTION(BlueprintPure, Category="Input")
    bool IsJumping() const;

    /**
     * Check if the player is currently firing
     */
    UFUNCTION(BlueprintPure, Category="Input")
    bool IsFiring() const;

    // Delegate delegates for input events
    FInputActionHandlerDynamicSignature OnMoveDelegate;
    FInputActionHandlerDynamicSignature OnLookDelegate;
    FInputActionHandlerDynamicSignature OnJumpDelegate;
    FInputActionHandlerDynamicSignature OnFireDelegate;

private:
    // Input values storage
    float MoveInputValue;
    float LookInputValue;
    bool bIsJumping;
    bool bIsFiring;

    // Player input component reference
    UPROPERTY()
    UPlayerInput* PlayerInput;

    // Input bindings
    UPROPERTY()
    UInputComponent* InputComponent;
};

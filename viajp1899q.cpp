#include "PlayerInputHandler.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "Camera/CameraComponent.h"

APlayerInputHandler::APlayerInputHandler()
{
    // Set this pawn to call Tick() every frame
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
    
    // Additional initialization code can go here
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
    
    // Handle movement based on input
    if (!MovementInput.IsZero())
    {
        AddMovementInput(GetActorForwardVector(), MovementInput.Y);
        AddMovementInput(GetActorRightVector(), MovementInput.X);
    }
}

void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    // Cast the input component to EnhancedInputComponent
    if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
    {
        // Binding movement actions
        EnhancedInputComponent->BindAction("MoveForward", ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveForward);
        EnhancedInputComponent->BindAction("MoveRight", ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveRight);
        
        // Binding look actions
        EnhancedInputComponent->BindAction("LookUp", ETriggerEvent::Triggered, this, &APlayerInputHandler::LookUp);
        EnhancedInputComponent->BindAction("Turn", ETriggerEvent::Triggered, this, &APlayerInputHandler::Turn);
        
        // Binding action actions
        EnhancedInputComponent->BindAction("Jump", ETriggerEvent::Started, this, &APlayerInputHandler::Jump);
        EnhancedInputComponent->BindAction("Fire", ETriggerEvent::Started, this, &APlayerInputHandler::Fire);
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        MovementInput.Y = Value;
    }
    else
    {
        MovementInput.Y = 0.0f;
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        MovementInput.X = Value;
    }
    else
    {
        MovementInput.X = 0.0f;
    }
}

void APlayerInputHandler::LookUp(float Value)
{
    AddControllerPitchInput(Value);
}

void APlayerInputHandler::Turn(float Value)
{
    AddControllerYawInput(Value);
}

void APlayerInputHandler::Jump()
{
    // Implement jump functionality
    ACharacter* Character = Cast<ACharacter>(GetPawn());
    if (Character)
    {
        Character->Jump();
    }
}

void APlayerInputHandler::Fire()
{
    // Implement fire functionality
    // This could trigger weapon firing, special ability, etc.
}
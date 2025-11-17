#include "PlayerInputHandler.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "InputMappingContext.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

	// Create input mapping context
	static ConstructorHelpers::FObjectFinder<UInputMappingContext> InputMappingObj(TEXT("/Game/Input/IMC_Player"));
	if (InputMappingObj.Succeeded())
	{
		InputMappingContext = InputMappingObj.Object;
	}

	// Create input actions
	static ConstructorHelpers::FObjectFinder<UInputAction> MoveForwardActionObj(TEXT("/Game/Input/IA_MoveForward"));
	static ConstructorHelpers::FObjectFinder<UInputAction> MoveRightActionObj(TEXT("/Game/Input/IA_MoveRight"));
	static ConstructorHelpers::FObjectFinder<UInputAction> LookUpActionObj(TEXT("/Game/Input/IA_LookUp"));
	static ConstructorHelpers::FObjectFinder<UInputAction> TurnActionObj(TEXT("/Game/Input/IA_Turn"));
	static ConstructorHelpers::FObjectFinder<UInputAction> JumpActionObj(TEXT("/Game/Input/IA_Jump"));

	if (MoveForwardActionObj.Succeeded()) MoveForwardAction = MoveForwardActionObj.Object;
	if (MoveRightActionObj.Succeeded()) MoveRightAction = MoveRightActionObj.Object;
	if (LookUpActionObj.Succeeded()) LookUpAction = LookUpActionObj.Object;
	if (TurnActionObj.Succeeded()) TurnAction = TurnActionObj.Object;
	if (JumpActionObj.Succeeded()) JumpAction = JumpActionObj.Object;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
	// Add input mapping context to player
	if (APlayerController* PlayerController = Cast<APlayerController>(Controller))
	{
		if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(PlayerController->GetLocalPlayer()))
		{
			Subsystem->AddMappingContext(InputMappingContext, 0);
		}
	}
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Called to bind functionality to input
void APlayerInputHandler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	// Set up action bindings
	if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(PlayerInputComponent))
	{
		// Jump
		if (JumpAction)
		{
			EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &APlayerInputHandler::Jump);
		}

		// Moving
		if (MoveForwardAction)
		{
			EnhancedInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveForward);
		}
		if (MoveRightAction)
		{
			EnhancedInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveRight);
		}

		// Looking
		if (LookUpAction)
		{
			EnhancedInputComponent->BindAction(LookUpAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::LookUp);
		}
		if (TurnAction)
		{
			EnhancedInputComponent->BindAction(TurnAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::Turn);
		}
	}
}

void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void APlayerInputHandler::LookUp(float Value)
{
	if (Value != 0.0f)
	{
		// Look up/down based on the value
		AddControllerPitchInput(Value);
	}
}

void APlayerInputHandler::Turn(float Value)
{
	if (Value != 0.0f)
	{
		// Turn left/right based on the value
		AddControllerYawInput(Value);
	}
}

void APlayerInputHandler::Jump()
{
	// Handle jump functionality
	if (bPressedJump)
	{
		Jump();
	}
	else
	{
		StopJumping();
	}
}
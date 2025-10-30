#include "PlayerInputHandler.h"
#include "Components/InputComponent.h"
#include "GameFramework/Character.h"
#include "GameFramework/Controller.h"
#include "Engine/World.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
	SetupInputComponent();
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

void APlayerInputHandler::SetupInputComponent()
{
	// Get the input component
	InputComp = Cast<UInputComponent>(GetComponentByClass(UInputComponent::StaticClass()));
	
	if (InputComp)
	{
		// Bind axis mappings
		InputComp->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
		InputComp->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
		
		// Bind action mappings
		InputComp->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
		InputComp->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
	}
}

void APlayerInputHandler::MoveForward(float Value)
{
	// Handle forward movement
	if (Value != 0.0f)
	{
		// Find the owning character and controller
		ACharacter* Character = Cast<ACharacter>(GetOwner());
		if (Character)
		{
			Character->AddMovementInput(Character->GetActorForwardVector(), Value);
		}
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	// Handle right movement
	if (Value != 0.0f)
	{
		// Find the owning character and controller
		ACharacter* Character = Cast<ACharacter>(GetOwner());
		if (Character)
		{
			Character->AddMovementInput(Character->GetActorRightVector(), Value);
		}
	}
}

void APlayerInputHandler::Jump()
{
	// Handle jump action
	ACharacter* Character = Cast<ACharacter>(GetOwner());
	if (Character)
	{
		Character->Jump();
	}
}

void APlayerInputHandler::Fire()
{
	// Handle fire action
	// Add custom firing logic here
}
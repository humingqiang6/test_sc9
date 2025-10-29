import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def process_image(input_path):
    """Load an image, display it, and save it with a random name."""
    # Load the image
    img = cv2.imread(input_path)
    
    if img is None:
        print(f"Error: Could not load image from {input_path}")
        return
    
    # Check if we're in a headless environment (no display)
    # We'll use environment variables to detect headless mode
    import os
    if os.environ.get('DISPLAY') is None:
        print("Running in headless environment, skipping image display...")
    else:
        try:
            cv2.imshow('Loaded Image', img)
            print("Displaying image. Press any key to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except:
            print("Could not display image, skipping display...")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save the image")

if __name__ == "__main__":
    # For this example, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a simple test image if it doesn't exist
    if not os.path.exists(test_image_path):
        test_img = np.zeros((300, 300, 3), dtype=np.uint8)
        test_img[:] = [255, 100, 100]  # Blue color
        cv2.rectangle(test_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(test_img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(test_image_path, test_img)
        print(f"Created test image: {test_image_path}")
    
    # Process the image
    process_image(test_image_path)
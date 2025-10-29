import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def create_opencv_script():
    """Create a Python script using OpenCV that loads and displays an image."""
    # Define the content of the OpenCV script
    script_content = '''import cv2
import numpy as np
import os

def main():
    # Create a simple test image if one doesn't exist
    test_image_path = "test_img.jpg"
    
    if not os.path.exists(test_image_path):
        test_img = np.zeros((300, 300, 3), dtype=np.uint8)
        test_img[:] = [255, 100, 100]  # Blue color
        cv2.rectangle(test_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(test_img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(test_image_path, test_img)
        print(f"Created test image: {test_image_path}")
    
    # Load the image
    img = cv2.imread(test_image_path)
    
    if img is None:
        print(f"Error: Could not load image from {test_image_path}")
        return
    
    # Check if we're in a headless environment (no display)
    # We'll use environment variables to detect headless mode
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
    
    # Save the image with a random filename
    import random
    import string
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".jpg"
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save the image")

if __name__ == "__main__":
    main()
'''
    
    # Generate a random filename for the Python script
    random_script_name = generate_random_filename(".py")
    
    # Write the script content to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved successfully as: {random_script_name}")
    
    return random_script_name

if __name__ == "__main__":
    create_opencv_script()
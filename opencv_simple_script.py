import cv2
import numpy as np
import random
import string
import os


def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}{extension}"


def main():
    # Create a sample image (since we don't know if a specific image exists)
    # In a real scenario, you would load an existing image with cv2.imread()
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Fill with orange color
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'OpenCV', (70, 160), 
                cv2.FONT_HERSHEY_SIMPLEX, 1.5, (255, 255, 255), 2)
    
    # Since we can't display in this environment, we'll skip the display part
    print("Image created successfully (skipping display in headless environment)")
    
    # Generate a random filename for the output image
    output_image_name = generate_random_filename(".jpg")
    cv2.imwrite(output_image_name, sample_image)
    print(f"Image saved as: {output_image_name}")
    
    # Now save this script to a randomly named .py file
    script_content = '''import cv2
import numpy as np
import random
import string
import os


def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}{extension}"


def main():
    # Create a sample image (since we don't know if a specific image exists)
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Fill with orange color
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'OpenCV', (70, 160), 
                cv2.FONT_HERSHEY_SIMPLEX, 1.5, (255, 255, 255), 2)
    
    # Since we can't display in this environment, we'll skip the display part
    print("Image created successfully (skipping display in headless environment)")
    
    # Generate a random filename for the output image
    output_image_name = generate_random_filename(".jpg")
    cv2.imwrite(output_image_name, sample_image)
    print(f"Image saved as: {output_image_name}")


if __name__ == "__main__":
    main()
'''
    
    # Write the script content to the randomly named file
    random_script_filename = generate_random_filename(".py")
    with open(random_script_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as: {random_script_filename}")


if __name__ == "__main__":
    main()
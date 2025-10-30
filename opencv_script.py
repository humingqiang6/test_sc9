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
    
    # Display the image
    cv2.imshow('Sample Image', sample_image)
    print("Displaying image. Press any key in the image window to continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the image window
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image (not the script) with a descriptive name since we need the script to be saved separately
    output_image_name = generate_random_filename(".jpg")  # Use .jpg for image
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
    return f"{{random_string}}{extension}"


def main():
    # Load an image (using a sample image since we don't know if a specific image exists)
    # In a real scenario, you would load an existing image with cv2.imread()
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Fill with orange color
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'OpenCV', (70, 160), 
                cv2.FONT_HERSHEY_SIMPLEX, 1.5, (255, 255, 255), 2)
    
    # Display the image
    cv2.imshow('Sample Image', sample_image)
    print("Displaying image. Press any key in the image window to continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the image window
    
    # Generate a random filename for the output image
    output_image_name = generate_random_filename(".jpg")
    cv2.imwrite(output_image_name, sample_image)
    print(f"Image saved as: {output_image_name}")


if __name__ == "__main__":
    main()
'''
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as: {random_filename}")


if __name__ == "__main__":
    main()
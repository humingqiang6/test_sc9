import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Print the random filename being used
    print(f"Random filename generated: {random_filename}")
    
    # Create the image processing script content
    script_content = '''import cv2
import sys

def main():
    # Load an image (you can replace this with your image path)
    image_path = input("Enter the path to your image (or press Enter to use a sample): ").strip()
    
    if not image_path:
        # Create a sample image if no path is provided
        print("Creating a sample image...")
        img = 255 * np.ones((400, 600, 3), dtype=np.uint8)  # White background
        cv2.rectangle(img, (100, 100), (500, 300), (0, 0, 255), -1)  # Red rectangle
        cv2.putText(img, 'Sample Image', (200, 200), cv2.FONT_HERSHEY_SIMPLEX, 2, (255, 255, 255), 3)
    else:
        # Load the image from the provided path
        img = cv2.imread(image_path)
        if img is None:
            print(f"Error: Could not load image from {image_path}")
            sys.exit()
    
    # Display the image
    cv2.imshow('Image', img)
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image to a new file (demonstration)
    output_path = "output_" + datetime.now().strftime("%Y%m%d_%H%M%S") + ".jpg"
    cv2.imwrite(output_path, img)
    print(f"Image saved as {output_path}")

if __name__ == "__main__":
    main()
'''
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as: {random_filename}")
    print("The script can load an image, display it, and save it with OpenCV.")
    
    # Also save the original script for reference
    original_script_content = '''import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Print the random filename being used
    print(f"Random filename generated: {random_filename}")
    
    # Create the image processing script content
    script_content = ''' + "'''" + '''import cv2
import sys

def main():
    # Load an image (you can replace this with your image path)
    image_path = input("Enter the path to your image (or press Enter to use a sample): ").strip()
    
    if not image_path:
        # Create a sample image if no path is provided
        print("Creating a sample image...")
        img = 255 * np.ones((400, 600, 3), dtype=np.uint8)  # White background
        cv2.rectangle(img, (100, 100), (500, 300), (0, 0, 255), -1)  # Red rectangle
        cv2.putText(img, 'Sample Image', (200, 200), cv2.FONT_HERSHEY_SIMPLEX, 2, (255, 255, 255), 3)
    else:
        # Load the image from the provided path
        img = cv2.imread(image_path)
        if img is None:
            print(f"Error: Could not load image from {image_path}")
            sys.exit()
    
    # Display the image
    cv2.imshow('Image', img)
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image to a new file (demonstration)
    output_path = "output_" + datetime.now().strftime("%Y%m%d_%H%M%S") + ".jpg"
    cv2.imwrite(output_path, img)
    print(f"Image saved as {output_path}")

if __name__ == "__main__":
    main()
''' + "'''"
    
    # Write the script content to the original file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as: {random_filename}")
    print("The script can load an image, display it, and save it with OpenCV.")

if __name__ == "__main__":
    main()
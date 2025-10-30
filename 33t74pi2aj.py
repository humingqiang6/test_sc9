import cv2
import sys
import numpy as np
from datetime import datetime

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

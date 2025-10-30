import os
import random
import string
from django.shortcuts import render
from django.http import HttpResponse


def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)


def another_view(request):
    """
    Another example view with different template.
    """
    context = {
        'message': 'Hello from Django view!',
        'data': {'name': 'John', 'age': 30}
    }
    
    return render(request, 'another_template.html', context)


def save_view_to_random_file():
    """
    Save the Django view to a randomly named .py file
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Get the content of the view
    view_content = '''from django.shortcuts import render
from django.http import HttpResponse


def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)


def another_view(request):
    """
    Another example view with different template.
    """
    context = {
        'message': 'Hello from Django view!',
        'data': {'name': 'John', 'age': 30}
    }
    
    return render(request, 'another_template.html', context)'''
    
    # Write to the random file
    with open(random_filename, 'w') as f:
        f.write(view_content)
    
    print(f"View saved to: {random_filename}")
    return random_filename


if __name__ == "__main__":
    save_view_to_random_file()
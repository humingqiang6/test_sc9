from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with the context
    return render(request, 'sample_template.html', context)

# Alternative view with HttpResponse for fallback
def simple_view(request):
    """
    A simple Django view returning an HttpResponse
    """
    html = """
    <html>
        <head><title>Simple Page</title></head>
        <body>
            <h1>Simple Django View</h1>
            <p>This is a simple response from Django.</p>
        </body>
    </html>
    """
    return HttpResponse(html)
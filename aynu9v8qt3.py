from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)

# Alternative view example with more functionality
def another_view(request):
    """
    Another example view with conditional logic
    """
    if request.method == 'POST':
        # Handle POST request
        context = {'message': 'POST request received!'}
    else:
        # Handle GET request
        context = {'message': 'Welcome to our site!'}
    
    return render(request, 'another_template.html', context)
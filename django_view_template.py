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

# Alternative view with additional logic
def another_view(request):
    """
    Another example Django view with more complex logic.
    """
    # Example of processing data before rendering
    import datetime
    current_time = datetime.datetime.now()
    
    context = {
        'page_title': 'Dynamic Page',
        'current_time': current_time,
        'user': request.user if request.user.is_authenticated else 'Guest'
    }
    
    return render(request, 'dynamic_template.html', context)
from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from the Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'sample_template.html', context)

# Alternative view with more complex logic
def another_view(request):
    """
    Another example of a Django view with template rendering
    """
    if request.method == 'GET':
        # Process GET request
        data = {
            'page_title': 'Welcome',
            'content': 'This is a sample Django view rendering a template.',
            'user_authenticated': request.user.is_authenticated if hasattr(request, 'user') else False
        }
        
        return render(request, 'another_template.html', data)
    else:
        return HttpResponse('Method not allowed', status=405)
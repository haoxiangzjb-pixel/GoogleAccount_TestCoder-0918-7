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
    
    # Render the template with the context
    return render(request, 'sample_template.html', context)

# Alternative view example with additional logic
def another_view(request):
    """
    Another example view with more complex logic.
    """
    # Some processing logic here
    user_data = {
        'username': request.user.username if request.user.is_authenticated else 'Guest',
        'is_authenticated': request.user.is_authenticated
    }
    
    context = {
        'page_title': 'Dashboard',
        'user_info': user_data,
        'welcome_message': f"Welcome, {user_data['username']}!"
    }
    
    return render(request, 'dashboard.html', context)
from django.shortcuts import render
from django.http import HttpResponse

def index_view(request):
    """
    A Django view that renders a template with dynamic content.
    """
    template_context = {
        'title': 'Home Page',
        'welcome_message': 'Welcome to our Django application!',
        'features': [
            'Fast rendering',
            'Easy to use',
            'Customizable templates'
        ]
    }
    
    # Rendering the template with context
    return render(request, 'home.html', template_context)

def about_view(request):
    """
    An about page view.
    """
    context = {
        'page_title': 'About Us',
        'description': 'Learn more about our company and services.'
    }
    
    return render(request, 'about.html', context)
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
    return render(request, 'sample_template.html', context)

# Alternative example with a more complex view
def detailed_view(request, item_id=None):
    """
    A more detailed Django view with parameters that renders a template.
    """
    # In a real application, you might fetch data from a database here
    context = {
        'item_id': item_id,
        'title': f'Detailed View for Item {item_id}' if item_id else 'Detailed View',
        'description': 'This view demonstrates how to pass parameters and render a template in Django.'
    }
    
    return render(request, 'detailed_template.html', context)
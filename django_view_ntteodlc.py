from django.shortcuts import render
from django.http import HttpResponse

def product_view(request):
    """
    A Django view that renders a product template with dynamic data.
    """
    context = {
        'title': 'Our Products',
        'products': [
            {'name': 'Product 1', 'price': '$19.99', 'description': 'High quality product'},
            {'name': 'Product 2', 'price': '$29.99', 'description': 'Premium version'},
            {'name': 'Product 3', 'price': '$39.99', 'description': 'Deluxe edition'}
        ],
        'company_name': 'My Company'
    }
    
    return render(request, 'products.html', context)

def contact_view(request):
    """
    A contact page view.
    """
    contact_info = {
        'page_title': 'Contact Us',
        'email': 'info@example.com',
        'phone': '+1-234-567-8900',
        'address': '123 Main St, City, State'
    }
    
    return render(request, 'contact.html', contact_info)
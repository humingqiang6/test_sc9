from django.shortcuts import render
from django.http import HttpResponse

def product_list_view(request):
    """
    A Django view that renders a product list template
    """
    products = [
        {'name': 'Laptop', 'price': 999.99},
        {'name': 'Phone', 'price': 599.99},
        {'name': 'Tablet', 'price': 399.99}
    ]
    
    context = {
        'products': products,
        'title': 'Product List'
    }
    
    return render(request, 'products/list.html', context)

def about_view(request):
    """
    A Django view that renders an about page
    """
    context = {
        'company_name': 'My Company',
        'founded_year': 2023,
        'mission': 'To provide excellent services'
    }
    
    return render(request, 'about.html', context)
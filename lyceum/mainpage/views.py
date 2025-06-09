from django.http import HttpResponse
from django.shortcuts import render
from mainpage.models import Admin

from django.core.cache import cache

# Create your views here.
#Test function for reading from db
def admins(request):
    cache_key = 'admins'
    cached_admins = cache.get(cache_key)  # Чтение из Redis
    if cached_admins is None:
        # Если в кеше нет - запрос к PostgreSQL
        cached_admins = Admin.objects.all()
        cache.set(cache_key, cached_admins, 300)  # Сохранение в Redis на 5 минут
    print(cached_admins)
    return HttpResponse(cached_admins)
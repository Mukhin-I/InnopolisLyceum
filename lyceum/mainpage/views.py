from django.http import HttpResponse
from django.shortcuts import render
from mainpage.models import Admin

from django.core.cache import cache
import logging
logger = logging.getLogger('app')

# Create your views here.
#Test function for reading from db
def admins(request):
    cache_key = 'admins'
    logger.info("got a request sended in redis")
    cached_admins = cache.get(cache_key)  # Чтение из Redis
    if cached_admins is None:
        logger.info("Cashe-MISS")
        # Если в кеше нет - запрос к PostgreSQL
        cached_admins = Admin.objects.all()
        cache.set(cache_key, cached_admins, 300)  # Сохранение в Redis на 5 минут
    else:
        logger.info("Cashe-HIT")
    print(cached_admins)
    return HttpResponse(cached_admins)
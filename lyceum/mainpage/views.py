from django.http import HttpResponse, JsonResponse
from django.shortcuts import render
from .models import Admin, HomePage

from django.core.cache import cache
import logging
logger = logging.getLogger('app')

# Create your views here.
#Test function for reading from db
def admins(request):
    """Получение списка администраторов"""
    cache_key = 'admins'
    logger.info("got a request sended in redis")
    cached_admins = cache.get(cache_key)  # Чтение из Redis
    if cached_admins is None:
        logger.info("Cache-MISS")
        # Если в кеше нет - запрос к PostgreSQL
        cached_admins = list(Admin.objects.all().values('id', 'login'))
        cache.set(cache_key, cached_admins, 300)  # Сохранение в Redis на 5 минут
    else:
        logger.info("Cache-HIT")
    return JsonResponse({'admins': cached_admins})

def admin_detail(request, admin_id):
    """Получение информации об администраторе"""
    try:
        admin = Admin.objects.get(id=admin_id)
        return JsonResponse({
            'id': admin.id,
            'login': admin.login
        })
    except Admin.DoesNotExist:
        return JsonResponse({'error': 'Admin not found'}, status=404)

from django.shortcuts import render, get_object_or_404
from django.core.paginator import Paginator
from django.http import JsonResponse
from .models import NewsPage, NewsIndexPage


# Wagtail автоматически создает views для всех Page-моделей
# Но можно добавить кастомные view для специальных случаев

def news_ajax_load(request):
    """AJAX загрузка новостей для бесконечной прокрутки"""
    page = request.GET.get('page', 1)
    news_pages = NewsPage.objects.live().order_by('-first_published_at')

    paginator = Paginator(news_pages, 6)  # 6 новостей на страницу
    news_page = paginator.get_page(page)

    news_data = []
    for news in news_page:
        news_data.append({
            'title': news.title,
            'url': news.url,
            'intro': news.intro,
            'publication_date': news.publication_date.strftime('%d.%m.%Y'),
            'author': news.author,
        })

    return JsonResponse({
        'news': news_data,
        'has_next': news_page.has_next(),
        'next_page_number': news_page.next_page_number() if news_page.has_next() else None
    })


def search_view(request):
    """Кастомный поиск по сайту"""
    query = request.GET.get('q', '')
    if query:
        # Используем встроенный поиск Wagtail
        from wagtail.models import Page
        results = Page.objects.live().search(query)
    else:
        results = []

    return render(request, 'search/search_results.html', {
        'query': query,
        'results': results,
    })

def mainpage(request):
    return render(request, 'index.html')
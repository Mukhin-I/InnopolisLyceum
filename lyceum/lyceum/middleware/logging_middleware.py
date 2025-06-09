import logging
import time
from django.core.cache import cache

logger = logging.getLogger('app')


class RequestLoggingMiddleware:
    def __init__(self, get_response):
        self.get_response = get_response

    def __call__(self, request):
        start_time = time.time()

        # Проверяем кеш перед запросом
        cache_key = f"page_{request.path}"
        cached_data = cache.get(cache_key)
        cache_status = "HIT" if cached_data else "MISS"

        response = self.get_response(request)

        # Вычисляем время ответа
        duration = int((time.time() - start_time) * 1000)  # в миллисекундах

        # Логируем только важные запросы (не статику)
        if not request.path.startswith('/static/') and not request.path.startswith('/media/'):
            logger.info(
                f"{request.method} {request.path} | Cache: {cache_status} | {response.status_code} | {duration}ms")

        return response
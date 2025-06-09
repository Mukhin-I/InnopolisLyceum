from django.http import HttpResponse
from django.views.decorators.csrf import csrf_exempt
from django.views.decorators.http import require_http_methods
import django_prometheus

@csrf_exempt
@require_http_methods(["GET"])
def metrics_view(request):
    from prometheus_client import generate_latest, REGISTRY
    return HttpResponse(
        generate_latest(REGISTRY),
        content_type="text/plain; charset=utf-8"
    )
from django.urls import path
from . import views

app_name = 'mainpage'

urlpatterns = [
    # Администраторы
    path('admins/', views.admins, name='admins'),
    path('admins/<int:admin_id>/', views.admin_detail, name='admin_detail'),

    # AJAX эндпоинты
    path('ajax/news/', views.news_ajax_load, name='news_ajax'),

    # Кастомный поиск
    path('search/', views.search_view, name='search'),

    # Wagtail автоматически обрабатывает все Page URLs
    # через основной urls.py проекта
]
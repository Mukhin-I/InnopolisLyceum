from django.contrib import admin
from wagtail_modeladmin.options import ModelAdmin, modeladmin_register
from .models import Announcement

# Для не-Page моделей можно использовать обычную Django админку
@admin.register(Announcement)
class AnnouncementAdmin(admin.ModelAdmin):
    list_display = ['title', 'is_active', 'priority', 'created_at']
    list_filter = ['is_active', 'priority']
    search_fields = ['title', 'content']
    ordering = ['-priority', '-created_at']

# Или использовать Wagtail ModelAdmin (более красивый интерфейс)
class AnnouncementWagtailAdmin(ModelAdmin):
    model = Announcement
    menu_label = 'Объявления'
    menu_icon = 'warning'
    list_display = ['title', 'is_active', 'priority', 'created_at']
    list_filter = ['is_active', 'priority']
    search_fields = ['title', 'content']

# Регистрируем в Wagtail админке
modeladmin_register(AnnouncementWagtailAdmin)
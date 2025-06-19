from django.db import models


# Create your models here.

class Admin(models.Model):
    id = models.IntegerField(primary_key=True)
    login = models.CharField(max_length=20)
    password = models.CharField(max_length=30)

    class Meta:
        managed = False  # Указываем Django не управлять этой таблицей
        db_table = "admin"  # Указываем имя существующей таблицы


class Receiver(models.Model):
    id = models.IntegerField(primary_key=True)
    email = models.CharField(max_length=50)
    date = models.DateField()

    class Meta:
        managed = False
        db_table = "receiver"


class News(models.Model):
    id = models.IntegerField(primary_key=True)
    admin_id = models.IntegerField()
    title = models.CharField(max_length=100)
    date = models.DateField()
    text = models.CharField()
    picture = models.CharField()
    topics = models.CharField()

    class Meta:
        managed = False
        db_table = "news"




class Event(models.Model):
    id = models.IntegerField(primary_key=True)
    admin_id = models.IntegerField()
    title = models.CharField(max_length=100)
    date = models.DateField()
    text = models.CharField(max_length=255)
    picture = models.CharField(max_length=255)

    class Meta:
        managed = False  # Не управлять таблицей через Django
        db_table = "event"


class Feedback(models.Model):
    id = models.IntegerField(primary_key=True)
    email = models.CharField(max_length=50)
    message = models.CharField()
    date = models.DateField()

    class Meta:
        managed = False
        db_table = "feedback"


from django.db import models
from django.core.cache import cache
from wagtail.models import Page
from wagtail.fields import RichTextField, StreamField
from wagtail.admin.panels import FieldPanel, MultiFieldPanel, InlinePanel
from wagtail.snippets.models import register_snippet
from wagtail import blocks
from wagtail.images.blocks import ImageChooserBlock
from modelcluster.fields import ParentalKey
from modelcluster.models import ClusterableModel
from modelcluster.models import ClusterableModel


# Сниппет для важных объявлений
@register_snippet
class Announcement(models.Model):
    title = models.CharField("Заголовок", max_length=200)
    content = RichTextField("Содержание")
    is_active = models.BooleanField("Активно", default=True)
    priority = models.IntegerField("Приоритет", default=0, help_text="Больше число = выше приоритет")
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        verbose_name = "Объявление"
        verbose_name_plural = "Объявления"
        ordering = ['-priority', '-created_at']

    def __str__(self):
        return self.title

    panels = [
        FieldPanel('title'),
        FieldPanel('content'),
        FieldPanel('is_active'),
        FieldPanel('priority'),
    ]


# Модель новости
class NewsPage(Page):
    publication_date = models.DateField("Дата публикации")
    author = models.CharField("Автор", max_length=100, blank=True)
    intro = RichTextField("Краткое описание", help_text="Отображается в списке новостей")
    body = StreamField([
        ('paragraph', blocks.RichTextBlock(label="Абзац")),
        ('image', ImageChooserBlock(label="Изображение")),
        ('quote', blocks.BlockQuoteBlock(label="Цитата")),
    ], blank=True, verbose_name="Содержание")

    # Настройки для типа страниц
    content_panels = Page.content_panels + [
        FieldPanel('publication_date'),
        FieldPanel('author'),
        FieldPanel('intro'),
        FieldPanel('body'),
    ]

    # SEO настройки
    promote_panels = Page.promote_panels + [
        FieldPanel('publication_date'),
    ]

    class Meta:
        verbose_name = "Новость"
        verbose_name_plural = "Новости"


# Индексная страница новостей
class NewsIndexPage(Page):
    intro = RichTextField("Введение", blank=True)

    content_panels = Page.content_panels + [
        FieldPanel('intro'),
    ]

    # Определяем, какие дочерние страницы разрешены
    subpage_types = ['mainpage.NewsPage']

    def get_context(self, request):
        context = super().get_context(request)
        # Получаем все новости, отсортированные по дате
        news_pages = self.get_children().live().order_by('-first_published_at')
        context['news_pages'] = news_pages
        return context

    class Meta:
        verbose_name = "Страница новостей"


# Главная страница
class HomePage(Page):
    # Героевая секция
    hero_title = models.CharField("Заголовок героевой секции", max_length=200, blank=True)
    hero_subtitle = RichTextField("Подзаголовок", blank=True)
    hero_image = models.ForeignKey(
        'wagtailimages.Image',
        null=True,
        blank=True,
        on_delete=models.SET_NULL,
        related_name='+',
        verbose_name="Изображение героевой секции"
    )

    # Основной контент
    body = StreamField([
        ('heading', blocks.CharBlock(label="Заголовок", form_classname="title")),
        ('paragraph', blocks.RichTextBlock(label="Абзац")),
        ('image', ImageChooserBlock(label="Изображение")),
        ('two_columns', blocks.StructBlock([
            ('left_column', blocks.RichTextBlock(label="Левая колонка")),
            ('right_column', blocks.RichTextBlock(label="Правая колонка")),
        ], label="Две колонки")),
        ('call_to_action', blocks.StructBlock([
            ('title', blocks.CharBlock(label="Заголовок")),
            ('text', blocks.RichTextBlock(label="Текст")),
            ('button_text', blocks.CharBlock(label="Текст кнопки")),
            ('button_link', blocks.URLBlock(label="Ссылка кнопки", required=False)),
        ], label="Призыв к действию")),
    ], blank=True, verbose_name="Основной контент")

    # Настройки отображения в админке
    content_panels = Page.content_panels + [
        MultiFieldPanel([
            FieldPanel('hero_title'),
            FieldPanel('hero_subtitle'),
            FieldPanel('hero_image'),
        ], heading="Героевая секция", classname="collapsible"),

        FieldPanel('body'),
    ]

    def get_context(self, request):
        context = super().get_context(request)

        # Добавляем активные объявления
        announcements = cache.get('active_announcements')
        if announcements is None:
            announcements = Announcement.objects.filter(is_active=True)[:3]
            cache.set('active_announcements', announcements, 300)  # 5 минут
        context['announcements'] = announcements

        # Добавляем последние новости
        latest_news = cache.get('latest_news')
        if latest_news is None:
            try:
                news_index = NewsIndexPage.objects.live().first()
                if news_index:
                    latest_news = news_index.get_children().live().order_by('-first_published_at')[:3]
                else:
                    latest_news = []
            except:
                latest_news = []
            cache.set('latest_news', latest_news, 600)  # 10 минут
        context['latest_news'] = latest_news

        return context

    # Ограничиваем количество главных страниц
    max_count = 1

    class Meta:
        verbose_name = "Главная страница"
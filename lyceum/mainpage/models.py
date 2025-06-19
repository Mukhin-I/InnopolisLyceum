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
    hero_title = models.CharField("Заголовок", max_length=255, default="Инновационный лицей будущего")
    hero_subtitle = models.CharField("Подзаголовок", max_length=255, default="Премиум образование")
    hero_description = models.TextField("Описание", default="Мы создаем образовательную экосистему, где традиции академического excellence сочетаются с передовыми педагогическими технологиями. Наш подход формирует не просто знания, а критическое мышление и способность к инновациям.")
    hero_image = models.ForeignKey(
        'wagtailimages.Image', null=True, blank=True, on_delete=models.SET_NULL, related_name='+'
    )

    advantages = StreamField([
        ('advantage', blocks.StructBlock([
            ('icon', blocks.CharBlock(label="Иконка (fa-class)")),
            ('number', blocks.CharBlock(label="Число/текст")),
            ('desc', blocks.CharBlock(label="Описание")),
        ])),
    ], blank=True, use_json_field=True, verbose_name="Преимущества")

    events = StreamField([
        ('event', blocks.StructBlock([
            ('image', ImageChooserBlock(label="Изображение")),
            ('date', blocks.CharBlock(label="Дата")),
            ('title', blocks.CharBlock(label="Заголовок")),
            ('desc', blocks.TextBlock(label="Описание")),
            ('time', blocks.CharBlock(label="Время")),
            ('location', blocks.CharBlock(label="Место")),
            ('link', blocks.URLBlock(label="Ссылка", required=False)),
        ])),
    ], blank=True, use_json_field=True, verbose_name="Мероприятия")

    faq = StreamField([
        ('faq_item', blocks.StructBlock([
            ('question', blocks.CharBlock(label="Вопрос")),
            ('answer', blocks.TextBlock(label="Ответ")),
        ])),
    ], blank=True, use_json_field=True, verbose_name="FAQ")

    content_panels = Page.content_panels + [
        FieldPanel('hero_title'),
        FieldPanel('hero_subtitle'),
        FieldPanel('hero_description'),
        FieldPanel('hero_image'),
        FieldPanel('advantages'),
        FieldPanel('events'),
        FieldPanel('faq'),
    ]

    max_count = 1

    class Meta:
        verbose_name = "Главная страница"


class TestModel(models.Model):
    name = models.CharField(max_length=100)
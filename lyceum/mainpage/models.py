from django.db import models
from django.core.cache import cache
from wagtail.models import Page, Orderable
from wagtail.fields import RichTextField, StreamField
from wagtail.admin.panels import FieldPanel, MultiFieldPanel, InlinePanel, PageChooserPanel
from wagtail.snippets.models import register_snippet
from wagtail import blocks
from wagtail.images.blocks import ImageChooserBlock
from modelcluster.fields import ParentalKey
from modelcluster.models import ClusterableModel
from modelcluster.models import ClusterableModel
from django.utils import timezone
from wagtail.images.models import Image
from wagtailmedia.models import Media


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
from wagtailmedia.models import Media
from wagtail.snippets.models import register_snippet
from wagtail import blocks
from wagtail.images.blocks import ImageChooserBlock
from modelcluster.fields import ParentalKey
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
    background_video = models.ForeignKey(
        'wagtailmedia.Media',
        null=True,
        blank=True,
        on_delete=models.SET_NULL,
        related_name='+',
        verbose_name='Фоновое видео',
        help_text='Оставьте поле пустым, чтобы проигрывалось видео по умолчанию.'
    )
    director_video = models.ForeignKey(
        'wagtailmedia.Media',
        null=True,
        blank=True,
        on_delete=models.SET_NULL,
        related_name='+',
        verbose_name='Видео с директором',
        help_text='Оставьте поле пустым, чтобы проигрывалось видео по умолчанию.'
    )
    faq1_title = models.CharField(
        verbose_name='Вопрос 1',
        max_length=255,
        default='Как поступить в лицей?',
        help_text='Заголовок первого вопроса'
    )
    faq1 = models.TextField(
        verbose_name='Ответ на вопрос 1',
        default='Для поступления необходимо успешно пройти вступительные испытания и соответствовать требованиям выбранной программы.'
    )
    faq2_title = models.CharField(
        verbose_name='Вопрос 2',
        max_length=255,
        default='Какие есть варианты оплаты?',
        help_text='Заголовок второго вопроса'
    )
    faq2 = models.TextField(
        verbose_name='Ответ на вопрос 2',
        default='Мы предлагаем гибкие условия оплаты: единовременная оплата со скидкой, рассрочка. Также доступны различные стипендии и гранты.'
    )
    faq3_title = models.CharField(
        verbose_name='Вопрос 3',
        max_length=255,
        default='Есть ли общежитие?',
        help_text='Заголовок третьего вопроса'
    )
    faq3 = models.TextField(
        verbose_name='Ответ на вопрос 3',
        default='Да, лицей предоставляет комфортабельные общежития для иногородних обучающихся. Стоимость проживания - от 1500 руб./мес.'
    )
    extra_faq = StreamField([
        ('faq', blocks.StructBlock([
            ('question', blocks.CharBlock(required=True, max_length=255, label='Вопрос')),
            ('answer', blocks.TextBlock(required=True, label='Ответ')),
        ], label='FAQ-вопрос')),
    ],
    null=True,
    blank=True,
    verbose_name='Дополнительные вопросы (FAQ)')
    max_count = 1

    # Roadmap (План поступления)
    roadmap_title1 = models.CharField(
        verbose_name='Название этапа 1',
        max_length=255,
        default='День открытых дверей'
    )
    roadmap_date1 = models.DateField(
        verbose_name='Дата этапа 1',
        default='2026-05-26'
    )
    roadmap_title2 = models.CharField(
        verbose_name='Название этапа 2',
        max_length=255,
        default='Регистрация'
    )
    roadmap_date2 = models.DateField(
        verbose_name='Дата этапа 2',
        default='2026-06-26'
    )
    roadmap_title3 = models.CharField(
        verbose_name='Название этапа 3',
        max_length=255,
        default='1 тур'
    )
    roadmap_date3 = models.DateField(
        verbose_name='Дата этапа 3',
        default='2026-07-26'
    )
    roadmap_title4 = models.CharField(
        verbose_name='Название этапа 4',
        max_length=255,
        default='2 тур'
    )
    roadmap_date4 = models.DateField(
        verbose_name='Дата этапа 4',
        default='2026-08-26'
    )
    roadmap_title5 = models.CharField(
        verbose_name='Название этапа 5',
        max_length=255,
        default='Вы - лицеист!'
    )
    roadmap_text5 = models.CharField(
        verbose_name='Текст этапа 5',
        max_length=255,
        default='Поздравляем!'
    )

    content_panels = Page.content_panels + [
        FieldPanel('background_video'),
        FieldPanel('director_video'),
        MultiFieldPanel([
            FieldPanel('roadmap_title1'),
            FieldPanel('roadmap_date1'),
            FieldPanel('roadmap_title2'),
            FieldPanel('roadmap_date2'),
            FieldPanel('roadmap_title3'),
            FieldPanel('roadmap_date3'),
            FieldPanel('roadmap_title4'),
            FieldPanel('roadmap_date4'),
            FieldPanel('roadmap_title5'),
            FieldPanel('roadmap_text5'),
        ], heading='План поступления (Roadmap)'),
        MultiFieldPanel([
            FieldPanel('faq1_title'),
            FieldPanel('faq1'),
            FieldPanel('faq2_title'),
            FieldPanel('faq2'),
            FieldPanel('faq3_title'),
            FieldPanel('faq3'),
        ], heading='FAQ (Главные вопросы и ответы)'),
        FieldPanel('extra_faq'),
    ]

    class Meta:
        verbose_name = "Главная страница"
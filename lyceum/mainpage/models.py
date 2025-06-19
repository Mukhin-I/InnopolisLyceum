from django.db import models

class Event(models.Model):
    title = models.CharField(max_length=200)
    description = models.TextField()
    date = models.DateField()
    start_time = models.TimeField()
    end_time = models.TimeField()
    location = models.CharField(max_length=100)
    image = models.ImageField(upload_to='events/', null=True, blank=True)

    class Meta:
        ordering = ['date', 'start_time']

    def __str__(self):
        return self.title

class FAQ(models.Model):
    ICON_COLORS = [
        ('#E91E63', 'Pink'),
        ('#FBC600', 'Yellow'),
        ('#5CA241', 'Green'),
        ('#0136B5', 'Blue'),
    ]

    question = models.CharField(max_length=200)
    short_answer = models.TextField()
    answer = models.TextField()
    icon_class = models.CharField(max_length=50, default='fa-solid fa-question')
    icon_color = models.CharField(max_length=7, choices=ICON_COLORS, default='#E91E63')
    order = models.IntegerField(default=0)

    class Meta:
        ordering = ['order']

    def __str__(self):
        return self.question 
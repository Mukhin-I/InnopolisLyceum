from django.db import models


# Create your models here.

class Admin(models.Model):
    id = models.IntegerField(primary_key=True)
    login = models.CharField(max_length=20)
    password = models.CharField(max_length=30)

    class Meta:
        db_table = "admin"


class Receiver(models.Model):
    id = models.IntegerField(primary_key=True)
    email = models.CharField()
    date = models.DateField()
    class Meta:
        db_table = "receiver"


class News(models.Model):
    id = models.IntegerField(primary_key=True)
    admin_id = models.IntegerField()
    title = models.CharField()
    date = models.DateField()
    text = models.CharField()
    picture = models.CharField()

    class Meta:
        db_table = "news"




class Event(models.Model):
    id = models.IntegerField(primary_key=True)
    admin_id = models.IntegerField()
    title = models.CharField()
    date = models.DateField()
    text = models.CharField()
    picture = models.CharField()

    class Meta:
        db_table = "event"


class Feedback(models.Model):
    id = models.IntegerField(primary_key=True)
    email = models.CharField()
    message = models.CharField()
    date = models.DateField()

    class Meta:
        db_table = "feedback"

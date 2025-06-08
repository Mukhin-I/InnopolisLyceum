from django.http import HttpResponse
from django.shortcuts import render

from mainpage.models import Admin


# Create your views here.
#Test function for reading from db
def admins(request):
    single = Admin.objects.all()
    print(single)
    return HttpResponse(single)
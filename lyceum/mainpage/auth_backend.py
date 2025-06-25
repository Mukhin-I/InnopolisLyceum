from django.contrib.auth.backends import BaseBackend
from django.contrib.auth.models import User
from mainpage.models import Admin

class AdminTableBackend(BaseBackend):
    def authenticate(self, request, username=None, password=None, **kwargs):
        try:
            admin = Admin.objects.get(login=username)
            if admin.password == password:
                # Проверяем, есть ли такой пользователь в Django
                user, created = User.objects.get_or_create(username=admin.login)
                # Если пользователь только что создан или пароль изменился в БД — обновляем пароль в Django
                if created or not user.check_password(password):
                    user.is_staff = True
                    user.is_superuser = True
                    user.set_password(password)  # Пароль будет храниться в Django в хэше, но сверяться будет с plain
                    user.save()
                return user
        except Admin.DoesNotExist:
            return None

    def get_user(self, user_id):
        try:
            return User.objects.get(pk=user_id)
        except User.DoesNotExist:
            return None 
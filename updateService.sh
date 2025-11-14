#!/bin/bash

git pull
#source venv/bin/activate  # если используется виртуальное окружение, раскомментировать
pip install -r requirements.txt
python manage.py migrate
#python manage.py collectstatic --noinput   # Собрать статические файлы (Django), если необходимо разкомментировать
#sudo systemctl restart gunicorn  # если используется Gunicorn, раскомментировать

npm install
npm run build
#rm -rf /var/www/html/*	 # Очистить директорию веб-сервера, если необходимо разкомментировать
#cp -r build/* /var/www/html/   # Скопировать собранные файлы в директорию веб-сервера, если необходимо разкомментировать
sudo systemctl restart nginx  # или sudo systemctl reload nginx, если необходимо заменить команду

echo "=== Обновление проекта Obmin завершено успешно ==="


# добавить в систему свой токен для обновления проекта
# Сделай файл исполняемым: chmod +x updateObmin.sh
# ./updateObmin.sh

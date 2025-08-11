FROM python:3.12

# Робоча директорія в контейнері
ENV APP_HOME /app
WORKDIR $APP_HOME

# Копіюємо всі файли проєкту
COPY . .

# Встановлюємо залежності
RUN pip install --no-cache-dir -r requirements.txt

# Відкриваємо порт для HTTP-сервера
EXPOSE 3000

# Команда запуску
ENTRYPOINT ["python", "main.py"]

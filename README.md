Главная страница http://localhost:1111/

Точкой входа в программу является файл Program.cs, лежащий по пути Server/src/WebApp

Информация о базе данных находится в Server/db/init.sql 

Админка: 
http://localhost:1111/admin
login: admin
password: admin123

Для запуска в докере необходимо изменить данные в конфиге appsettings.json на эти:
{
  "StaticDirectoryPath": "static",
  "Domain": "http://+",
  "Port": "1111",
  "ConnectionString": "Host=db;Port=5432;Database=tourism;Username=touruser;Password=tourpass"
}
Также необходимо подставить данные своей бд

После этого необходимо ввести команду docker-compose up --build в консоли
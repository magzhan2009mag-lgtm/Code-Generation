/// Тестовые данные в виде JSON-строки (как будто пришли с сервера).
const usersJson = '''
[
  {
    "id": 1,
    "name": "Magzhan Serik",
    "email": "magzhan@example.com",
    "isOnline": true,
    "favourite_colors": ["blue", "black"],
    "address": {"city": "Taraz", "street": "Tole bi 12", "zip_code": "080000"}
  },
  {
    "id": 2,
    "name": "Aruzhan Bek",
    "email": "aruzhan@example.com",
    "address": {"city": "Almaty", "street": "Abay 45"}
  },
  {
    "id": 3,
    "name": "Daniyar Nur",
    "email": "daniyar@example.com",
    "favourite_colors": ["green"],
    "address": {"city": "Astana", "street": "Kabanbay 7", "zip_code": "010000"}
  }
]
''';

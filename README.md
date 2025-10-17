
## Simple painter - Приложение для рисования оригинальных холствов на своём Iphone или Ipad

## Особенности
- **Хранение изображений в облаке Firebase и галерее**
- **Возможность импорта фото из галереи телефоне**
- **Разнообразие цветовой палитры**
- **Возможность делиться своими шедеврами с другими**

## Требования
- Устройство с IOS 15+

## Стэк технологий
- Flutter 3.0+
- Dart 3.0 +
- Firebase

## Архитектура приложения

- **Auth**: модуль авторизации юзера
- **Painter**: модуль рисования на холсте
- **Galery**: модуль галереи с отображением проектов и возможностью взаимодействия с ними
- **Notification**: модуль взаимодействия с уведомлениями
- **Media module**: модуль для взаимодействия с медиа контентом и локальной галереей устройства
- **Internet connected**: модуль для определения подключения юзера к интернету

## Структура базы данных Firebase

- **Users** (Коллекция)
  - `{userId}` (Документ: UserModel)
    - Поля:
      - `id`: String (UID пользователя)
      - `name`: String (Имя пользователя)
      - `email`: String (Email пользователя)
      - `createdAt`: int (Дата создания аккаунта в миллисекундах эпохи)
    - **Gallery** (Подколлекция)
      - `{galleryItemId}` (Документ: GalleryItemModel)
        - Поля:
          - `id`: String (ID элемента галереи)
          - `userId`: String (ID юзера создавшего рисунок)
          - `createdAt`: int (Дата создания в миллисекундах эпохи)
          - `updatedAt`: int (Дата обновления в миллисекундах эпохи)
          - `image`: List String (массив чанков с байтами изображения)
          - `originalSize`: Map {height , width} (Словарь со значениями размера оригинального холста,на котором создан рисунок)
          - `points`: List map  (Массив объектов `DrawingItem`,в которых хранятся данные о точках точек на холсте):
            - `DrawingItem`:
                - `color` (int): цвет точки на холсте
                - `point` (Map): Offset координаты точки на холсте, `dx` и`dy`
                - `strokeWidth` (int): ширина точки на холсте

## Используемые зависимости

`flutter_riverpod: 3.0.3`, `shared_preferences: 2.5.3`, `firebase_core: 4.2.0`, `firebase_auth: 6.1.1`, `cloud_firestore: 6.0.3`, `go_router: 16.2.5`, `connectivity_plus: 7.0.0`, `flutter_native_splash: 2.4.6`, `image_picker: 1.2.0`, `path_provider: 2.1.5`, `permission_handler: 12.0.1`, `flutter_svg: 2.2.1`, `image_gallery_saver_plus: 4.0.1`, `share_plus: 12.0.0`, `uuid: 4.5.1`, `flutter_local_notifications: 19.4.2`
## Скриншоты
![screen1](assets/screenshots/screen1.png)
![screen2](assets/screenshots/screen2.png)
![screen3](assets/screenshots/screen3.png)

## Контакты
- Автор: [@sergapunia](https://t.me/sergapunia)
- Email: sergapunia@gmail.com
- GitHub: [sergapunia](https://github.com/sergapunia)

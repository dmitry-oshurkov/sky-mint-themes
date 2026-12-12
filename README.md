# Sky-Mint Themes

Тёмно-синяя вариация Mint-Y для Cinnamon — собирается только как
`Sky-Mint-Y-Dark-<color>`.

## Графические изменения

- **Панель** полностью прозрачная, текст и иконки получили тень
  `1px 1px 3px black` для читаемости на любых обоях.
- **Меню, уведомления и панель избранного** используют полупрозрачный
  сине-серый фон `rgba(55, 65, 85, 0.85)`.
- **Все выпадающие меню** (главное меню, календарь, профиль и т.п.)
  получили скругление `6px` со всех сторон и отступ `2px` от панели.
- **Кнопки рабочих пространств** без рамки и фона; активная кнопка
  больше не заливается акцентным цветом.

## Сборка в Docker

Собирает темы и складывает готовое дерево `usr/share/themes` в `dist/`
(без `.deb`):

```sh
make docker
```

Установить для текущего пользователя:

```sh
mkdir -p ~/.local/share/themes
cp -a dist/usr/share/themes/. ~/.local/share/themes/
```

Только тему Sky-Mint для текущего пользователя:

```sh
cp -a dist/usr/share/themes/Sky-Mint-Y-Dark-* ~/.local/share/themes/
```

Или установить системно:

```sh
sudo cp -a dist/usr/share/themes/. /usr/share/themes/
```

Без `make`:

```sh
docker build -t sky-mint-themes .
rm -rf dist && mkdir -p dist
docker run --rm -u "$(id -u):$(id -g)" -v "$PWD/dist:/out" sky-mint-themes
```

Собрать архив с темами:

```sh
docker run --rm --entrypoint tar sky-mint-themes \
  -C /usr/share/themes -czf - . > sky-mint-themes.tar.gz
mkdir -p dist/usr/share/themes
tar -xzf sky-mint-themes.tar.gz -C dist/usr/share/themes
```

"""Generate the launcher icons and the static device illustration for Qt Quick 2.0."""
import io
from pathlib import Path

from PIL import Image

try:
    from PySide6.QtCore import QBuffer, QIODevice, QPointF, QRectF, Qt
    from PySide6.QtGui import QColor, QImage, QLinearGradient, QPainter, QPainterPath, QPen
    _QT = True
except ImportError:
    _QT = False

_SOURCE = Path(__file__).resolve().parent / 'qml' / 'carplay-icon-black-bg.png'
_GREEN = Path(__file__).resolve().parent / 'qml' / 'carplay-icon-green-wikimedia.png'
_ARTWORK = None
_GREEN_ART = None
# The head unit tile shows ~120px of artwork inside a 176px icon (720 / 1056 in the old layout).
_VISIBLE_FRAC = 720 / 1056


class IconImage:
    """PIL-backed image with the same ``save`` surface ``build.py`` expects from ``QImage``."""

    def __init__(self, image: Image.Image):
        self._image = image

    def save(self, path, fmt=None, quality=-1):
        self._image.save(path, 'PNG')
        return True


def _drop_solid_backdrop(im: Image.Image, *, lum_max: int = 48) -> Image.Image:
    """Turn opaque black (or near-black) backdrop transparent; keep the white glyph."""
    im = im.copy()
    px = im.load()
    for y in range(im.height):
        for x in range(im.width):
            r, g, b, a = px[x, y]
            if a < 8:
                continue
            if r > 190 and g > 190 and b > 190:
                continue
            if max(r, g, b) <= lum_max:
                px[x, y] = (0, 0, 0, 0)
    return im


def _artwork(*, transparent_backdrop: bool):
    global _ARTWORK
    if _ARTWORK is None:
        im = Image.open(_SOURCE).convert('RGBA')
        bbox = im.getbbox()
        if bbox:
            w, h = bbox[2] - bbox[0], bbox[3] - bbox[1]
            side = max(w, h)
            cx, cy = (bbox[0] + bbox[2]) / 2, (bbox[1] + bbox[3]) / 2
            square = (
                int(cx - side / 2),
                int(cy - side / 2),
                int(cx + side / 2),
                int(cy + side / 2),
            )
            im = im.crop(square)
        _ARTWORK = im
    im = _ARTWORK.copy()
    if transparent_backdrop:
        im = _drop_solid_backdrop(im)
    return im


def _composite(size, visible_frac, transparent_backdrop: bool):
    art = _artwork(transparent_backdrop=transparent_backdrop)
    canvas = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    inner = max(1, round(size * visible_frac))
    scaled = art.resize((inner, inner), Image.Resampling.LANCZOS)
    offset = ((size - inner) // 2, (size - inner) // 2)
    canvas.alpha_composite(scaled, offset)
    return IconImage(canvas)


def car():
    # For the iPhone's screen, which rounds the corners itself.
    return _composite(120, 1.0, transparent_backdrop=False)


def draw(size):
    # Head-unit tiles and launcher: no opaque square behind the glyph.
    return _composite(size, _VISIBLE_FRAC, transparent_backdrop=True)


def _green_artwork():
    global _GREEN_ART
    if _GREEN_ART is None:
        path = _GREEN if _GREEN.is_file() else Path(__file__).resolve().parent / 'qml' / 'carplay-icon-green-src.png'
        im = Image.open(path).convert('RGBA')
        bbox = im.getbbox()
        if bbox:
            w, h = bbox[2] - bbox[0], bbox[3] - bbox[1]
            side = max(w, h)
            cx, cy = (bbox[0] + bbox[2]) / 2, (bbox[1] + bbox[3]) / 2
            square = (
                int(cx - side / 2),
                int(cy - side / 2),
                int(cx + side / 2),
                int(cy + side / 2),
            )
            im = im.crop(square)
        _GREEN_ART = im
    return _GREEN_ART.copy()


def draw_green(size):
    """Full-screen header: official green squircle (2400px Wikimedia source, scaled)."""
    art = _green_artwork()
    canvas = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    inner = max(1, round(size * _VISIBLE_FRAC))
    scaled = art.resize((inner, inner), Image.Resampling.LANCZOS)
    offset = ((size - inner) // 2, (size - inner) // 2)
    canvas.alpha_composite(scaled, offset)
    return IconImage(canvas)


if _QT:

    def gradient(x, y, w, h, *colors):
        brush = QLinearGradient(x, y, x + w, y + h)
        for i, color in enumerate(colors):
            brush.setColorAt(i / (len(colors) - 1), QColor(color))
        return brush

    def rounded(p, x, y, w, h, radius, brush):
        p.setBrush(QColor(brush) if isinstance(brush, str) else brush)
        p.drawRoundedRect(QRectF(x, y, w, h), radius, radius)

    def wallpaper(p, x, y, w, h, radius):
        p.save()
        frame = QPainterPath()
        frame.addRoundedRect(QRectF(x, y, w, h), radius, radius)
        p.setClipPath(frame)
        p.translate(x, y)
        p.scale(w / 100, h / 100)
        p.fillRect(QRectF(0, 0, 100, 100), gradient(0, 0, 45, 80, '#11268c', '#374fff', '#9d77ff'))
        for start, curve, colors in [
            (46, (45, 100, 52, -15, 110, 8), ('#765aff', '#51eafa', '#167af9')),
            (30, (42, 24, 58, 110, 110, 55), ('#82faff', '#1683ff', '#2333bc')),
            (93, (38, 104, 57, 48, 110, 41), ('#151889', '#3c44f0', '#ce90ff')),
            (65, (48, 63, 58, 108, 110, 73), ('#0748db', '#12209e', '#601fce')),
        ]:
            path = QPainterPath(QPointF(-5, start))
            path.cubicTo(*curve)
            path.lineTo(110, 105)
            path.lineTo(-5, 105)
            p.fillPath(path, gradient(0, start, 100, 0, *colors))
        p.restore()

    def arrow(p, x, y, scale):
        p.save()
        p.translate(x, y)
        p.scale(scale, scale)
        p.rotate(28)
        path = QPainterPath(QPointF(0, -31))
        path.lineTo(23, 24)
        path.lineTo(0, 13)
        path.lineTo(-23, 24)
        path.closeSubpath()
        p.setPen(QPen(QColor('white'), 4, Qt.PenStyle.SolidLine, Qt.PenCapStyle.RoundCap, Qt.PenJoinStyle.RoundJoin))
        p.setBrush(QColor('white'))
        p.drawPath(path)
        p.restore()

    def canvas(w, h):
        image = QImage(w, h, QImage.Format.Format_ARGB32_Premultiplied)
        image.fill(0)
        p = QPainter(image)
        p.setRenderHint(QPainter.RenderHint.Antialiasing)
        p.setPen(Qt.PenStyle.NoPen)
        return image, p

    def devices():
        image, p = canvas(1680, 1040)
        p.scale(4, 4)
        for x, y, w, h, r in [(4, 6, 364, 226, 31), (298, 48, 115, 208, 26)]:
            rounded(p, x, y, w, h, r, gradient(x, y, w, h, '#aabad5', '#343749', '#777f96', '#30364b'))
            rounded(p, x + 2, y + 2, w - 4, h - 4, r - 2, '#0b0c12')
            wallpaper(p, x + 9, y + 9, w - 18, h - 18, r - 9)
        arrow(p, 166, 119, 1.65)
        rounded(p, 335, 62, 41, 11, 6, '#050508')
        rounded(p, 334, 238, 43, 3, 1.5, 'white')
        p.end()
        return image.scaled(420, 260, Qt.AspectRatioMode.IgnoreAspectRatio, Qt.TransformationMode.SmoothTransformation)

else:

    def devices():
        raise RuntimeError('devices() requires PySide6')


if __name__ == '__main__':
    folder = Path(__file__).resolve().parent / 'qml'
    for name, size in [('logo', 106), ('icon', 84), ('app_pane', 84), ('mini', 80), ('tile', 176)]:
        if not draw(size).save(str(folder / (name + '.png'))):
            raise RuntimeError(name)
    if not draw_green(106).save(str(folder / 'logo-green.png')):
        raise RuntimeError('logo-green')
    if _QT:
        if not devices().save(str(folder / 'devices.png')):
            raise RuntimeError('devices')
    buffer = io.BytesIO()
    car()._image.save(buffer, 'PNG')
    data = buffer.getvalue()
    lines = [','.join(map(str, data[i:i + 32])) + ',' for i in range(0, len(data), 32)]
    (folder.parent / 'src' / 'icon.h').write_text(
        '#pragma once\n// The app\'s icon for the iPhone\'s screen, 120 x 120, a PNG. Made by icon.py.\n'
        'static const unsigned char CarIcon[]={\n' + '\n'.join(lines) + '\n};\n'
    )
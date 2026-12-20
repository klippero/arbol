class PeoplePhoto < ApplicationRecord
  belongs_to :person
  belongs_to :photo

  # Returns [[x%,y%], ...] or nil. Falls back to rect if only x/y/w/h stored.
  def display_points
    pts = read_attribute(:points)
    if pts.present?
      JSON.parse(pts) rescue nil
    elsif read_attribute(:x).present?
      x, y, w, h = read_attribute(:x), read_attribute(:y), read_attribute(:width), read_attribute(:height)
      [[x, y], [x + w, y], [x + w, y + h], [x, y + h]]
    end
  end

  # centro y tamaño del contorno, en % de la foto (0-100)
  def display_bbox
    pts = display_points
    return nil unless pts&.any?
    xs = pts.map { |p| p[0] }
    ys = pts.map { |p| p[1] }
    { cx: (xs.min + xs.max) / 2.0, cy: (ys.min + ys.max) / 2.0, w: xs.max - xs.min, h: ys.max - ys.min }
  end

  # datos del contorno para que la foto destacada centre y haga zoom sobre
  # la cara de la persona. El contorno marca el cuerpo entero, así que, a
  # falta de datos de detección facial, se asume que la cabeza está en el
  # tramo superior del contorno. top/head_h están en % del alto de la foto;
  # head_w en % del ancho. El cálculo final (altura de cabeza, punto de
  # enfoque vertical y zoom) se hace en el cliente (ver _foto_destacada),
  # porque depende de las proporciones reales de la foto y del contenedor:
  # head_w no se puede comparar con head_h sin saber esa proporción
  def zoom_focus
    bbox = display_bbox
    return { cx: 50.0, top: 19.0, head_h: 25.0, head_w: 25.0 } unless bbox

    top = bbox[:cy] - bbox[:h] / 2.0
    { cx: bbox[:cx], top: top, head_h: bbox[:h] * 0.35, head_w: bbox[:w] * 0.9 }
  end
end

module TreeHelper
    # nombre y cada apellido de la persona en su propia línea, para las cajas del
    # árbol genealógico y de parentesco; si no hay ningún dato usa el mismo texto
    # de fallback que Person#fullname_o_sin_identificar
    def persona_nombre_lineas(persona)
        partes = [persona.name, persona.surname, persona.surname2].map(&:presence).compact
        return "(sin identificar)" if partes.empty?
        safe_join(partes, tag.br)
    end

    # expande (offset hacia fuera) un polígono de puntos [x,y] en % una distancia d,
    # usando el bisector miter de cada vértice; usado para que el hueco "hole" del
    # contorno en las fotos quede un poco más grande que el contorno original
    def expand_polygon(pts, d)
        n = pts.length
        return pts if n < 3
        # winding: shoelace signed area (>0 = CW en coordenadas y-abajo de SVG)
        area2 = 0.0
        n.times { |i| j = (i + 1) % n; area2 += pts[i][0] * pts[j][1] - pts[j][0] * pts[i][1] }
        s = area2 >= 0 ? 1.0 : -1.0   # 1 = CW → la perpendicular a la derecha apunta hacia fuera
        res = []
        n.times { |i|
            p0, p1, p2 = pts[(i - 1 + n) % n], pts[i], pts[(i + 1) % n]
            ax, ay = p1[0] - p0[0], p1[1] - p0[1]; la = Math.sqrt(ax * ax + ay * ay)
            bx, by = p2[0] - p1[0], p2[1] - p1[1]; lb = Math.sqrt(bx * bx + by * by)
            if la < 1e-10 || lb < 1e-10
                res << p1
                next
            end
            ax /= la; ay /= la; bx /= lb; by /= lb
            # normales hacia fuera (perpendicular derecha para CW, izquierda para CCW)
            n1x, n1y = s * ay, -s * ax
            n2x, n2y = s * by, -s * bx
            # offset miter: mueve d unidades perpendicular a cada arista
            denom = 1.0 + n1x * n2x + n1y * n2y
            sc = denom.abs > 0.15 ? [d / denom, d * 4.0].min : d
            res << [p1[0] + (n1x + n2x) * sc, p1[1] + (n1y + n2y) * sc]
        }
        res
    end
end

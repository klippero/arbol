class TreeController < ApplicationController

  before_action :authenticate_user!

  def new
    @root_family_id = params[:f] || Family.first.id
  end

  def familia_json
    f = Family.find(params[:f].to_i)
    render json: {
      id:       f.id,
      marriage_date: f.marriagedate ? IncompleteDate.new(date: f.marriagedate, accurate: f.marriagedateAcc).to_s : nil,
      consorts: f.consorts.map { |p| persona_json_arbol(p) },
      children: f.children.sort_by { |c| c.birthorder || 99 }.map { |p| persona_json_arbol(p) }
    }
  end

  def familia
    @f = Family.find(params[:f].to_i)

    family_size = (@f.consorts + @f.children).size
    scored = Photo.all.map { |photo| [photo, photo.familyMatch(@f)] }

    perfect = scored.select { |_, fm| fm == 1 }.map(&:first)
    @photos = if perfect.any?
      perfect
    else
      scored.select { |_, fm| (fm * family_size) >= 2 }.map(&:first)
    end
  end

  def persona
    if params[:p]
      @p = Person.find(params[:p].to_i)
      @impersonate_candidate = @p
      @photos = @p.photos.includes(:people, people_photos: :person).sort_by { |p| p.date || Date.new(0) }
      @f = @p.childrenof
    else
      @p = nil
      @photos = Photo.all.sort_by { |p| p.date || Date.new(0) }
    end
  end

  def apellidos
    @p = Person.find(params[:p].to_i)
  end

  def parentesco
    @p = Person.find(params[:p].to_i)
    @caminos = effective_person ? Person.paths_between(effective_person, @p) : []
    @filas_por_camino = @caminos.map { |camino| Person.parentesco_filas(camino) }
  end

  def arbol
    @p = Person.find(params[:p].to_i)
    @root_family_id = @p.childrenof_id || @p.consortof.first&.id
  end

  def mis_fotos
    @p = effective_person
    @photos = @p.owned_photos.includes(:people, people_photos: :person).sort_by { |p| p.date || Date.new(0) }
  end

  # listado completo de todas las personas, en texto monoespaciado pensado para imprimir
  def print
    @people = Person.includes(:childrenof, consortof: :children).order(:id)
  end

  def foto
    @photo = Photo.find(params[:id])
    @back_person = Person.find_by(id: params[:p]) if params[:p].present?
    @back_family = Family.find_by(id: params[:f]) if params[:f].present?
  end

  def fechas
    eventos = []
    kind_order = { nacimiento: 0, defuncion: 1 }
    related_ids = effective_person ? Person.related_to_ids(effective_person) : nil

    nacimientos = Person.where.not(birthdate: nil)
    nacimientos = nacimientos.where(id: related_ids) if related_ids
    nacimientos.find_each do |p|
      inc = IncompleteDate.new(date: p.birthdate, accurate: p.birthdateAcc)
      next unless inc.month? && inc.day?
      t = inc.to
      days = t[:days2sameDay]
      next if days.nil?
      eventos << {
        person: p,
        kind: :nacimiento,
        next_date: t[:nextSameDay],
        days: days
      }
    end

    defunciones = Person.where.not(death: nil)
    defunciones = defunciones.where(id: related_ids) if related_ids
    defunciones.find_each do |p|
      next unless p.fallecio?
      di = IncompleteDate.new(date: p.death, accurate: p.deathAcc)
      next unless di.month? && di.day?
      t = di.to
      days = t[:days2sameDay]
      next if days.nil?
      eventos << {
        person: p,
        kind: :defuncion,
        next_date: t[:nextSameDay],
        days: days
      }
    end

    @eventos = eventos.sort_by do |e|
      [
        e[:days],
        e[:person].fullname.to_s,
        kind_order[e[:kind]]
      ]
    end
  end

  def personas_buscar
    q = params[:q].to_s.strip
    if q.length < 2
      render json: []
      return
    end

    tokens = normalize_busqueda(q).split(/\s+/).reject(&:blank?)

    related_ids = effective_person ? Person.related_to_ids(effective_person) : nil
    scope = Person.all
    scope = scope.where(id: related_ids) if related_ids

    people = scope.select do |p|
      haystack = normalize_busqueda(
        [p.name, p.surname, p.surname2, p.birthplace, p.deathplace,
         p.birthdate&.year, p.death&.year].join(" ")
      )
      tokens.all? { |t| haystack.include?(t) }
    end

    people = people.sort_by { |p| [p.surname.to_s, p.name.to_s] }.first(25)
    render json: people.map { |p|
      {
        id: p.id,
        label: p.fullname.strip,
        dates: p.dates,
        url: tree_persona_path(p: p.id)
      }
    }
  end

  def cumples
    puts 1
  end

  def versiones
    @versiones = [
      {
        version: "v4.2",
        fecha: "en desarrollo",
        actual: true,
        cambios: [
          "Nueva página /tree/print: listado completo de todas las personas en formato texto, pensado para imprimir",
          "Las personas registradas sin nombre ni apellidos se indican como \"(sin identificar)\" en vez de dejar un hueco en blanco",
          "Las familias uniparentales (un solo progenitor identificado) se señalan con la etiqueta \"Padre:\"/\"Madre:\" y, en el caso de los hijos con su propia familia uniparental, con un icono de un solo anillo y la palabra \"uniparental\""
        ],
        fixes: [
          "La sección \"½ hermanos\" de la ficha de persona daba error cuando esa familia no tenía un segundo cónyuge registrado",
          "Una persona nacida el 29 de febrero y ya fallecida rompía con error 500 la ficha de cualquiera relacionado con ella (padres, hermanos, cónyuge o hijos)"
        ]
      },
      {
        version: "v4.1",
        fecha: "29/11/2026",
        actual: false,
        cambios: [
          "Página \"Mis fotos\" con las fotos de las que eres propietario, ordenadas cronológicamente",
          "Diagrama de parentesco: se prioriza el parentesco de sangre sobre el político cuando hay varios caminos posibles, y se muestran TODAS las relaciones cuando hay más de una (sangre y política a la vez, o varias de sangre)",
          "Gestión de usuarios: listado, edición y borrado (solo administrador), con fecha del último acceso"
        ],
        fixes: [
          "Los botones de borrar en todas las páginas de gestión ahora piden confirmación de verdad",
          "Se puede alejar el zoom por debajo del 100% al recortar personas en una foto",
          "El buscador de personas (home, menú y selectores) ya no distingue tildes",
          "En fotos con varias personas, las etiquetas con el nombre ya no se solapan entre sí"
        ]
      },
      {
        version: "v4.0",
        fecha: "1/11/2026",
        actual: false,
        cambios: [
          "Identificación de usuarios con personas",
          "Navegar la aplicación como si fuese otro usuario (solo para el administrador)",
          "Relación de propiedad de foto con personas en lugar de texto",
          "Diagrama de parentesco",
          "Identificación del género sin necesidad de un diccionario completo",
          "Nuevas relaciones: tío/tía política, bisabuelo, tatarabuelo"
        ],
        fixes: [
          "Detección de parientes políticos",
          "Si la persona buscada ya no existe se redirige a la home en vez de dar error"
        ]
      },
      {
        version: "v3.0",
        fecha: "4/10/2026",
        actual: false,
        cambios: [
          "Contornos de personas en las fotos: mostrar/ocultar por protagonista o para todos",
          "El buscador y la home solo muestran personas con relación familiar (sanguínea o política)"
        ],
        fixes: [
          "Fechas y edades en el listado de próximas fechas",
          "Numeración y maquetación del listado de personas al pie de fotos"
        ]
      },
      {
        version: "v2.0",
        fecha: "6/6/2026",
        actual: false,
        cambios: [
          "Buscador de personas y listado de próximas fechas (nacimientos y defunciones)",
          "Relación de primo segundo",
          "Página individual de foto",
          "Listado fluido de personas al pie de las fotos",
          "Poder editar una foto sin tener que volver a subirla"
        ],
        fixes: [
          "Fechas, fotos sin imagen, nombres y apellidos"
        ]
      },
      {
        version: "v1.0",
        fecha: "11/7/2023",
        actual: false,
        cambios: [
          "Versión original de la aplicación, hecha antes de usar IA: árbol genealógico, páginas de persona y familia, gestión de fotos y autenticación"
        ]
      }
    ]
  end

  private

  def persona_json_arbol(p)
    {
      id: p.id, name: p.name, fullname: p.fullname, dates: p.dates,
      childrenof_id: p.childrenof_id,
      consortof: p.consortof.map(&:id),
      marriages: p.consortof.map { |f| { family_id: f.id, spouse: f.otherconsort(p) } }
    }
  end

  def normalize_busqueda(s)
    I18n.transliterate(s.to_s).downcase
  end
end

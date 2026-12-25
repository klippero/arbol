class VersionHistory
    ALL = [
        {
            version: "v4.4",
            fecha: "25/12/2026",
            actual: true,
            cambios: [
                "Ficha de persona: la foto destacada pasa a ocupar el ancho completo cuando los datos no caben a su lado",
                "Página de apellidos: resumen con el número de apellidos, generaciones y posición alcanzada en el linaje, y el apellido conocido más antiguo",
                "Nueva página con el árbol genealógico (ascendientes y descendientes) de una persona, con el mismo diagrama que la página de parentesco, enlazada como \"árbol\" justo debajo de los apellidos en la ficha de persona"
            ],
            menores: [
                "Página de versiones: los cambios menores se muestran en un apartado propio, entre los cambios principales y los fixes",
                "Foto destacada de la ficha de persona: la edad y el número de foto se muestran juntos (por ejemplo \"33 años - 1/4\") en la esquina superior derecha, y de quién es la foto en la esquina inferior",
                "Recuadro de la foto destacada más grande",
                "Página de apellidos: los apellidos desconocidos consecutivos se agrupan en una sola línea con \"---\"",
                "Ficha de persona: resumen de apellidos más compacto (por ejemplo \"hasta el 60 (<1859)\")",
                "Foto destacada de la ficha de persona: se navega también con las flechas izquierda/derecha del teclado",
                "Foto destacada de la ficha de persona: icono de ajustes junto al propietario para elegir qué contornos mostrar, y se aplican también a esa foto"
            ],
            fixes: [
                "Ficha de persona en escritorio: quedaba demasiado espacio en blanco entre la foto y la tabla de datos cuando se apilaban",
                "Diagrama de parentesco: en móvil, una relación entre hermanos podía mostrarse como si fuese una generación distinta",
                "Foto destacada de la ficha de persona: cuando no se podía calcular la edad quedaba un guión suelto delante del contador (por ejemplo \"- 1/3\")"
            ]
        },
        {
            version: "v4.3",
            fecha: "21/12/2026",
            actual: false,
            cambios: [
                "Foto destacada de la ficha de persona: navegación con flechas (escritorio) o deslizando el dedo (móvil), y overlay con la edad en cada foto",
                "Ficha de persona en escritorio: nacimiento, defunción, apellidos, relación y padres se muestran junto a la foto destacada, bajando debajo de ella si no caben al lado"
            ],
            menores: [
                "El número de versión del menú y del pie de login/registro se coge automáticamente de esta página",
                "Página de apellidos: enlace a toda la línea",
                "Página de parentesco: título con el parentesco entre paréntesis",
                "Enlace para volver en las páginas de apellidos y parentesco",
                "Espacio junto a los iconos de anillos (pareja) en hijos y hermanos, para que no queden pegados a los nombres",
                "Las fotos de la sección \"Fotos\" y la página de foto individual ocupan el ancho completo de la pantalla en móvil"
            ],
            fixes: [
                "Página de apellidos: se quitaba el paréntesis duplicado de la edad",
                "El zoom automático de la foto destacada era excesivo e inconsistente entre fotos de la misma persona, y cortaba la cabeza cuando la persona estaba cerca del borde"
            ]
        },
        {
            version: "v4.2",
            fecha: "19/12/2026",
            actual: false,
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
    ].freeze

    # la última versión de la lista (publicada o en desarrollo), para
    # mostrarla en el menú y en el pie de la página de login
    def self.actual
        ALL.first[:version]
    end
end

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="TurismoCauca.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <title>Turismo en el Cauca</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="StyleSheet.css" rel="stylesheet" />

</head>

<body>

    <form id="form1" runat="server">

        <!-- HERO -->
        <section class="hero">

            <div class="overlay"></div>

            <div class="hero-content text-center">

                <h1 class="titulo animate-title">
                    Turismo en el Cauca
                </h1>

                <p class="subtitulo">
                    Descubre la riqueza cultural, natural y gastronómica del Cauca.
                </p>

                <a href="#subregiones" class="btn btn-success btn-lg boton-explorar">
                    Explorar destinos
                </a>

            </div>

            <div class="flecha">
                ↓
            </div>

        </section>


        <!-- SUBREGIONES -->
        <section id="subregiones" class="container py-5">

            <div class="text-center mb-5">

                <h2 class="fw-bold text-success">
                    Subregiones del Cauca
                </h2>

                <p class="text-muted">
                    Explora los paisajes y culturas del departamento.
                </p>

            </div>

            <div class="row g-4" id="contenedorSubregiones"></div>

        </section>


        <!-- GALERIA -->
        <section class="galeria py-5">

            <div class="container">

                <div class="text-center text-white mb-5">

                    <h2 class="fw-bold">
                        Galería Turística
                    </h2>

                    <p>
                        Vive la experiencia visual del Cauca.
                    </p>

                </div>

                <div class="row g-4" id="contenedorGaleria"></div>

            </div>

        </section>

        <!-- MODAL -->
        <div class="modal fade" id="modalTurismo" tabindex="-1" aria-hidden="true">

            <div class="modal-dialog modal-lg modal-dialog-centered">

                <div class="modal-content">

                    <div class="modal-header">

                        <h5 class="modal-title" id="tituloModal">
                            Destino Turístico
                        </h5>

                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>

                    </div>

                    <div class="modal-body">

                        <img id="imagenModal" class="img-fluid rounded mb-4" style="width:100%; height:400px; object-fit:cover;" />

                        <p id="descripcionModal"></p>

                    </div>

                </div>

            </div>

        </div>

        <!-- FOOTER -->
        <footer class="footer text-center">

            <h3>
                Descubre el Cauca
            </h3>

            <p>
                Turismo, cultura y naturaleza en un solo lugar.
            </p>

        </footer>

    </form>

    <!-- SCRIPTS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        // Datos inyectados desde el servidor C#
        const imagenes = <%= DatosJson %>;

        // FUNCIÓN GLOBAL: Disponible correctamente para cualquier llamado
        function mostrarDetalle(nombre, descripcion, imagen) {
            document.getElementById("tituloModal").innerText = nombre;
            document.getElementById("descripcionModal").innerText = descripcion;
            document.getElementById("imagenModal").src = imagen;

            const modalElemento = document.getElementById("modalTurismo");

            // SOLUCIÓN: Intenta obtener una instancia existente, si no, crea una nueva
            let modal = bootstrap.Modal.getInstance(modalElemento);
            if (!modal) {
                modal = new bootstrap.Modal(modalElemento);
            }

            modal.show();
        }


        window.addEventListener("DOMContentLoaded", () => {

            // 1. ASIGNAR FONDO HERO
            if (imagenes.hero) {
                document.querySelector(".hero").style.backgroundImage = `url('${imagenes.hero}')`;
            }

            // 2. RENDERIZAR SUBREGIONES
            const contenedor = document.querySelector("#contenedorSubregiones");

            if (imagenes.subregiones && contenedor) {
                const totalSubregiones = imagenes.subregiones.length;

                imagenes.subregiones.forEach((subregion, index) => {
                    // 1. Determinar el efecto lateral (par = izquierda, impar = derecha)
                    let claseEfecto = (index % 2 === 0) ? "revelar-izquierda" : "revelar-derecha";

                    // 2. Variable para modificar el tamaño de la columna si es necesario
                    let claseColumna = "col-md-6";

                    // 3. SOLUCIÓN: Si es el último elemento y el total es impar (como el elemento 7)
                    if (index === totalSubregiones - 1 && totalSubregiones % 2 !== 0) {
                        claseColumna = "col-md-8 mx-auto"; // Se hace un poco más ancha y se centra horizontalmente
                        claseEfecto = "animar-scroll";       // Usamos el efecto de abajo hacia arriba para que no venga desfasada de los lados
                    }

                    contenedor.innerHTML += `
        <div class="${claseColumna} ${claseEfecto}">
            <div class="card tarjeta h-100 shadow-lg">
                <img src="${subregion.imagen}" class="card-img-top imagen-card" alt="${subregion.nombre}" />
                <div class="card-body">
                    <h3 class="text-success fw-bold">${subregion.nombre}</h3>
                    <p>${subregion.descripcion}</p>
                    <button type="button" class="btn btn-success btn-ver-mas" 
                            data-nombre="${subregion.nombre}" 
                            data-descripcion="${subregion.descripcion}" 
                            data-imagen="${subregion.imagen}">
                        Ver más
                    </button>
                </div>
            </div>
        </div>
    `;
                });




                // DELEGACIÓN DE EVENTOS: Escucha eficiente de clics en el contenedor padre
                contenedor.addEventListener("click", function (e) {
                    const boton = e.target.closest(".btn-ver-mas");
                    if (boton) {
                        mostrarDetalle(
                            boton.dataset.nombre,
                            boton.dataset.descripcion,
                            boton.dataset.imagen
                        );
                    }
                });
            }

            // 3. RENDERIZAR GALERÍA
            const galeria = document.querySelector("#contenedorGaleria");
            if (imagenes.galeria && galeria) {
                imagenes.galeria.forEach((img, index) => {
                    const claseRetraso = `retraso-${(index % 3) + 1}`; // En base 3 porque la galería tiene 3 columnas

                    galeria.innerHTML += `
        <div class="col-md-4 animar-scroll ${claseRetraso}">
            <img src="${img}" class="img-fluid galeria-item" data-imagen="${img}" data-index="${index}" />
        </div>
    `;
                });

                // Escuchamos los clics en las imágenes de la galería
                galeria.addEventListener("click", function (e) {
                    const imagenClicada = e.target.closest(".galeria-item");

                    if (imagenClicada) {
                        // Reutilizamos el modal enviando un título fijo y descripción vacía
                        mostrarDetalle(
                            "Galería Fotográfica",
                            "",
                            imagenClicada.dataset.imagen
                        );
                    }
                });
            }

            // ==========================================
            // OBSERVADOR DE SCROLL (SUBIR Y BAJAR)
            // ==========================================
            const opciones = {
                root: null,
                rootMargin: "-50px 0px", // Margen superior e inferior para activar la animación de forma más precisa
                threshold: 0.1          // Se activa apenas se asoma el 10% del elemento
            };

            const observador = new IntersectionObserver((entradas) => {
                entradas.forEach(entrada => {
                    if (entrada.isIntersecting) {
                        // Si BAJAS y el elemento entra a la pantalla
                        entrada.target.classList.add("visible");
                    } else {
                        // Si SUBES (o bajas de largo) y el elemento sale de la pantalla
                        entrada.target.classList.remove("visible");
                    }
                });
            }, opciones);

            // Activamos la vigilancia sobre todos los tipos de animaciones dinámicas
            setTimeout(() => {
                // Seleccionamos las tres clases separadas por comas
                document.querySelectorAll(".animar-scroll, .revelar-izquierda, .revelar-derecha").forEach(elemento => {
                    observador.observe(elemento);
                });
            }, 50);




        });
    </script>
</body>
</html>

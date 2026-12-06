<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="vehiculos" />
<%@ include file="/WEB-INF/views/layout/menu-cliente.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Mis vehículos</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/mi-panel">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Mis vehículos</li>
            </ol>
        </nav>
    </div>
    <div class="page-header-acciones">
        <button type="button" class="btn btn-primary" id="btnNuevoVehiculo"
                data-bs-toggle="modal" data-bs-target="#modalVehiculo"
                data-id="0" data-placa="" data-marca="" data-modelo=""
                data-anio="" data-color="" data-tipo="">
            <i class="fa-solid fa-plus me-1"></i>Nuevo vehículo
        </button>
    </div>
</div>

<script>
    (function () {
        var sidebar = document.querySelector(".sidebar");
        if (sidebar && sidebar.querySelector('a[href$="/dashboard"], a[href$="/usuarios"]')) {
            window.location.reload();
        }
    })();
</script>

<style>
    .vehiculo-foto, .vehiculo-placeholder {
        width: 100%; height: 160px; object-fit: cover;
        border-top-left-radius: var(--bs-card-inner-border-radius, .375rem);
        border-top-right-radius: var(--bs-card-inner-border-radius, .375rem);
    }
    .vehiculo-placeholder {
        display: flex; align-items: center; justify-content: center;
        background: var(--vz-light, #f3f6f9); color: var(--vz-gray-400, #ced4da); font-size: 3.5rem;
    }
    .vehiculo-preview {
        width: 100%; max-height: 190px; object-fit: cover; border-radius: .375rem;
        border: 1px solid var(--vz-gray-300, #e9ebec);
    }
</style>

<div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-3">
    <div class="text-muted small">
        <i class="fa-solid fa-circle-info me-1"></i>
        Registra los vehículos que vas a llevar al lavado. Puedes cambiar la foto cuando quieras.
    </div>
    <span class="badge badge-primary"><c:out value="${fn:length(vehiculos)}" /> vehículo(s)</span>
</div>

<div class="row g-3">
    <c:forEach var="v" items="${vehiculos}" varStatus="fila">
        <div class="col-12 col-sm-6 col-xl-4">
            <div class="card h-100">
                <c:choose>
                    <c:when test="${not empty v.foto}">
                        <img class="vehiculo-foto" src="${ctx}/archivos?nombre=${fn:escapeXml(v.foto)}"
                             alt="Foto del vehículo ${fn:escapeXml(v.placa)}" loading="lazy">
                    </c:when>
                    <c:otherwise>
                        <div class="vehiculo-placeholder" role="img" aria-label="Sin fotografía">
                            <i class="fa-solid fa-car-side" aria-hidden="true"></i>
                        </div>
                    </c:otherwise>
                </c:choose>

                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start gap-2">
                        <div>
                            <h5 class="card-title mb-1"><c:out value="${v.descripcion}" /></h5>
                            <span class="badge badge-info"><c:out value="${v.placa}" /></span>
                        </div>
                        <span class="text-muted small">#<c:out value="${v.id}" /></span>
                    </div>
                    <ul class="list-unstyled small text-muted mt-3 mb-0">
                        <li><i class="fa-solid fa-palette me-1"></i>Color: <span class="text-body"><c:out value="${empty v.color ? '—' : v.color}" /></span></li>
                        <li><i class="fa-regular fa-calendar me-1"></i>Año: <span class="text-body"><c:out value="${v.anio}" /></span></li>
                        <li><i class="fa-solid fa-car-side me-1"></i>Tipo: <span class="text-body"><c:out value="${empty v.tipo ? '—' : v.tipo}" /></span></li>
                    </ul>
                </div>
                <div class="card-footer bg-transparent d-flex gap-2">
                    <button type="button" class="btn btn-sm btn-outline-primary flex-grow-1"
                            data-bs-toggle="modal" data-bs-target="#modalVehiculo"
                            data-id="${v.id}"
                            data-placa="${fn:escapeXml(v.placa)}"
                            data-marca="${fn:escapeXml(v.marca)}"
                            data-modelo="${fn:escapeXml(v.modelo)}"
                            data-anio="${fn:escapeXml(v.anio)}"
                            data-color="${fn:escapeXml(v.color)}"
                            data-tipo="${fn:escapeXml(v.tipo)}">
                        <i class="fa-solid fa-pen-to-square me-1"></i>Editar
                    </button>
                    <form method="post" action="${ctx}/cliente/vehiculos"
                          data-confirmar="¿Eliminar el vehículo ${fn:escapeXml(v.placa)}?"
                          data-confirmar-tipo="peligro">
                        <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                        <input type="hidden" name="accion" value="eliminar">
                        <input type="hidden" name="id" value="${v.id}">
                        <button type="submit" class="btn btn-sm btn-outline-danger" title="Eliminar vehículo">
                            <i class="fa-solid fa-trash"></i>
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </c:forEach>

    <c:if test="${empty vehiculos}">
        <div class="col-12">
            <div class="card">
                <div class="empty-state py-5">
                    <i class="fa-solid fa-car-side"></i>
                    <span class="empty-state-titulo">Todavía no tienes vehículos</span>
                    <span class="empty-state-texto">Agrega uno para poder agendar servicios de lavado.</span>
                    <button type="button" class="btn btn-primary mt-2" data-bs-toggle="modal" data-bs-target="#modalVehiculo"
                            data-id="0" data-placa="" data-marca="" data-modelo="" data-anio="" data-color="" data-tipo="">
                        <i class="fa-solid fa-plus me-1"></i>Nuevo vehículo
                    </button>
                </div>
            </div>
        </div>
    </c:if>
</div>

<div class="modal fade" id="modalVehiculo" tabindex="-1" aria-labelledby="modalVehiculoTitulo" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <%-- Multipart: el filtro CSRF lee getParameter(), que NO ve campos de un
                 formulario multipart. El token viaja también en la URL de acción. --%>
            <form method="post"
                  action="${ctx}/cliente/vehiculos?_csrf=${fn:escapeXml(sessionScope.csrf)}"
                  enctype="multipart/form-data"
                  autocomplete="off" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalVehiculoTitulo">Nuevo vehículo</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="id" value="0">

                    <div class="row g-3">
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="placa">Placa</label>
                            <input type="text" class="form-control text-uppercase" id="placa" name="placa" maxlength="7"
                                   data-mayusculas placeholder="ABC-123"
                                   pattern="[A-Za-z]{2,3}-?[0-9]{3}[A-Za-z]?"
                                   title="La placa debe tener el formato ABC-123 (2 o 3 letras y 3 números)."
                                   required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="marca">Marca</label>
                            <input type="text" class="form-control" id="marca" name="marca" maxlength="50"
                                   data-solo-letras placeholder="Toyota"
                                   pattern="[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+([ '.-][A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+)*"
                                   title="La marca solo puede tener letras y espacios, sin números."
                                   required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="modelo">Modelo</label>
                            <input type="text" class="form-control" id="modelo" name="modelo" maxlength="50"
                                   placeholder="Yaris"
                                   pattern="[A-Za-z0-9ÁÉÍÓÚÜÑáéíóúüñ][A-Za-z0-9ÁÉÍÓÚÜÑáéíóúüñ .-]*"
                                   title="El modelo solo puede tener letras, números, espacios y guiones."
                                   required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="anio">Año</label>
                            <input type="text" class="form-control" id="anio" name="anio" maxlength="4"
                                   data-solo-digitos inputmode="numeric" placeholder="2020" pattern="\d{4}"
                                   title="El año debe tener exactamente 4 dígitos (ej. 2020)."
                                   required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="color">Color</label>
                            <input type="text" class="form-control" id="color" name="color" maxlength="30"
                                   data-solo-letras placeholder="Blanco"
                                   pattern="[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+([ '.-][A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+)*"
                                   title="El color solo puede tener letras y espacios, sin números."
                                   required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="tipo">Categoría</label>
                            <select class="form-select" id="tipo" name="tipo" required>
                                <option value="">Selecciona una categoría</option>
                                <c:forEach var="cat" items="${categorias}">
                                    <option value="${cat}" ${cat == vehiculo.tipo ? 'selected' : ''}><c:out value="${cat}" /></option>
                                </c:forEach>
                                <c:if test="${not empty vehiculo.tipo and not categorias.contains(vehiculo.tipo)}">
                                    <option value="${fn:escapeXml(vehiculo.tipo)}" selected><c:out value="${vehiculo.tipo}" /></option>
                                </c:if>
                            </select>
                        </div>
                        <div class="col-12">
                            <label class="form-label" for="foto">Fotografía del vehículo</label>
                            <input type="file" class="form-control" id="foto" name="foto"
                                   accept="image/jpeg,image/png,image/webp"
                                   aria-describedby="fotoAyuda">
                            <div id="fotoAyuda" class="form-text">Opcional. Formatos permitidos: JPG, PNG y WEBP. Si eliges otra, reemplaza la foto actual.</div>
                            <img id="fotoPreview" class="vehiculo-preview mt-3 d-none" alt="Vista previa de la fotografía seleccionada">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary">
                        <i class="fa-solid fa-floppy-disk me-1"></i>Guardar vehículo
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    (function () {
        var modal = document.getElementById("modalVehiculo");
        var titulo = document.getElementById("modalVehiculoTitulo");
        var idEl = modal ? modal.querySelector('input[name="id"]') : null;
        var foto = document.getElementById("foto");
        var preview = document.getElementById("fotoPreview");
        var urlPreview = null;

        function limpiarPreview() {
            if (urlPreview) {
                URL.revokeObjectURL(urlPreview);
                urlPreview = null;
            }
            if (preview) {
                preview.classList.add("d-none");
                preview.removeAttribute("src");
            }
        }

        document.querySelectorAll('[data-bs-target="#modalVehiculo"]').forEach(function (boton) {
            boton.addEventListener("click", function () {
                if (titulo) {
                    titulo.textContent = (boton.dataset.id && boton.dataset.id !== "0")
                        ? "Editar vehículo" : "Nuevo vehículo";
                }
                limpiarPreview();
            });
        });

        if (modal) {
            modal.addEventListener("hidden.bs.modal", limpiarPreview);
        }

        if (foto && preview) {
            foto.addEventListener("change", function () {
                limpiarPreview();
                if (foto.files && foto.files[0]) {
                    urlPreview = URL.createObjectURL(foto.files[0]);
                    preview.src = urlPreview;
                    preview.classList.remove("d-none");
                }
            });
        }
    })();
</script>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>

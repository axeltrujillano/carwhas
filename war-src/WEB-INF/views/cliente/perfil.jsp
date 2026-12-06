<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="perfil" />
<%@ include file="/WEB-INF/views/layout/menu-cliente.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Mi perfil</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/mi-panel">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Mi perfil</li>
            </ol>
        </nav>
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

<div class="row g-3">
    <div class="col-12 col-lg-7">
        <div class="card h-100">
            <div class="card-header">
                <span class="card-header-tabla"><i class="fa-solid fa-user-pen text-primary me-2"></i>Mis datos</span>
            </div>
            <div class="card-body">
                <form method="post" action="${ctx}/cliente/perfil" autocomplete="off" data-cargando novalidate>
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">

                    <div class="row g-3">
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="nombres">Nombres</label>
                            <input type="text" class="form-control" id="nombres" name="nombres" maxlength="60"
                                   value="${fn:escapeXml(cliente.nombres)}" data-solo-letras
                                   pattern="[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+([ '-][A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+)*"
                                   title="Los nombres solo pueden tener letras, espacios, apóstrofos y guiones."
                                   required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="apellidos">Apellidos</label>
                            <input type="text" class="form-control" id="apellidos" name="apellidos" maxlength="60"
                                   value="${fn:escapeXml(cliente.apellidos)}" data-solo-letras
                                   pattern="[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+([ '-][A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+)*"
                                   title="Los apellidos solo pueden tener letras, espacios, apóstrofos y guiones."
                                   required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="dni">DNI</label>
                            <input type="text" class="form-control" id="dni" name="dni" maxlength="8"
                                   value="${fn:escapeXml(cliente.dni)}" data-solo-digitos
                                   inputmode="numeric" pattern="[0-9]{8}"
                                   title="El DNI debe tener exactamente 8 dígitos."
                                   required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="celular">Celular</label>
                            <input type="text" class="form-control" id="celular" name="celular" maxlength="9"
                                   value="${fn:escapeXml(cliente.telefono)}" data-solo-telefono
                                   inputmode="tel" pattern="[0-9]{9}"
                                   title="El celular debe tener exactamente 9 dígitos."
                                   required>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="email">Correo electrónico</label>
                            <input type="email" class="form-control" id="email" name="email" maxlength="100"
                                   value="${fn:escapeXml(cliente.email)}"
                                   title="Ingresa un correo electrónico válido."
                                   required>
                        </div>
                    </div>

                    <hr class="my-4">

                    <h6 class="mb-1"><i class="fa-solid fa-lock me-1"></i>Cambiar contraseña</h6>
                    <p class="text-muted small mb-3">Deja el campo “Nueva contraseña” vacío para conservar tu contraseña actual.</p>

                    <div class="row g-3">
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="passwordActual">Contraseña actual</label>
                            <input type="password" class="form-control" id="passwordActual" name="passwordActual"
                                   autocomplete="current-password" maxlength="100">
                            <div class="form-text">Solo si vas a cambiarla.</div>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="password">Nueva contraseña</label>
                            <input type="password" class="form-control" id="password" name="password"
                                   autocomplete="new-password" maxlength="100" minlength="8"
                                   pattern="(?=.*[A-Za-z])(?=.*[0-9]).{8,}"
                                   title="Mínimo 8 caracteres, con al menos una letra y un número.">
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="confirmar">Confirmar contraseña</label>
                            <input type="password" class="form-control" id="confirmar" name="confirmar"
                                   autocomplete="new-password" maxlength="100" minlength="8">
                        </div>
                    </div>

                    <div class="d-flex flex-wrap gap-2 mt-4">
                        <button type="submit" class="btn btn-primary">
                            <i class="fa-solid fa-floppy-disk me-1"></i>Guardar cambios
                        </button>
                        <a href="${ctx}/mi-panel" class="btn btn-outline-secondary">Volver a mi panel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="col-12 col-lg-5">
        <div class="card h-100">
            <div class="card-header">
                <span class="card-header-tabla"><i class="fa-solid fa-id-card text-primary me-2"></i>Resumen</span>
            </div>
            <div class="card-body">
                <div class="text-center mb-3">
                    <c:choose>
                        <c:when test="${not empty sessionScope.usuario.foto}">
                            <img src="${ctx}/archivos?nombre=${fn:escapeXml(sessionScope.usuario.foto)}"
                                 class="foto-preview" width="80" height="80" alt="Foto de perfil"
                                 onerror="this.onerror=null;this.src='${ctx}/assets/images/users/avatar-1.jpg';">
                        </c:when>
                        <c:otherwise>
                            <span class="rounded-circle d-inline-flex align-items-center justify-content-center bg-primary text-white" style="width:72px;height:72px;">
                                <i class="fa-solid fa-user fa-2x"></i>
                            </span>
                        </c:otherwise>
                    </c:choose>
                    <h5 class="mt-2 mb-0"><c:out value="${cliente.nombreCompleto}" /></h5>
                    <span class="text-muted small">Cliente #<c:out value="${cliente.id}" /></span>
                </div>
                <ul class="list-group list-group-flush">
                    <li class="list-group-item d-flex justify-content-between">
                        <span class="text-muted">DNI</span><span class="fw-semibold"><c:out value="${cliente.dni}" /></span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between">
                        <span class="text-muted">Celular</span><span class="fw-semibold"><c:out value="${empty cliente.telefono ? '—' : cliente.telefono}" /></span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between">
                        <span class="text-muted">Correo</span><span class="fw-semibold text-break"><c:out value="${cliente.email}" /></span>
                    </li>
                </ul>
                <div class="alert alert-light border small mt-3 mb-0">
                    <i class="fa-solid fa-circle-info me-1"></i>
                    Tus datos se usan para contactarte sobre tus reservas y servicios.
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    (function () {
        var form = document.querySelector('form[action="${ctx}/cliente/perfil"]');
        if (!form) {
            return;
        }
        var actual = document.getElementById("passwordActual");
        var nueva = document.getElementById("password");
        var confirmar = document.getElementById("confirmar");

        function limpiarErrores() {
            actual.setCustomValidity("");
            nueva.setCustomValidity("");
            confirmar.setCustomValidity("");
            actual.required = false;
        }

        [actual, nueva, confirmar].forEach(function (campo) {
            if (campo) {
                campo.addEventListener("input", limpiarErrores);
            }
        });

        form.addEventListener("submit", function () {
            limpiarErrores();
            if (!nueva.value) {
                // Sin nueva contraseña no se exige la actual ni la confirmación.
                return;
            }
            actual.required = true;
            if (nueva.value !== confirmar.value) {
                confirmar.setCustomValidity("La confirmación no coincide con la nueva contraseña.");
            }
        });
    })();
</script>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>

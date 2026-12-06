<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="perfil" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Mi perfil</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Mi perfil</li>
            </ol>
        </nav>
    </div>
</div>

<div class="row g-3">
    <div class="col-12 col-md-6">
        <div class="card shadow-sm">
            <div class="card-body">
                <div class="d-flex align-items-center gap-3 mb-3">
                    <c:choose>
                        <c:when test="${not empty sessionScope.usuario.foto}">
                            <img src="${ctx}/archivos?nombre=${fn:escapeXml(sessionScope.usuario.foto)}"
                                 class="foto-preview" width="64" height="64" alt="Foto de perfil"
                                 onerror="this.onerror=null;this.src='${ctx}/assets/images/users/avatar-1.jpg';">
                        </c:when>
                        <c:otherwise>
                            <img src="${ctx}/assets/images/users/avatar-1.jpg" class="foto-preview"
                                 width="64" height="64" alt="Avatar">
                        </c:otherwise>
                    </c:choose>
                    <div>
                        <h5 class="card-title mb-1">Mis datos</h5>
                        <div class="text-muted small"><c:out value="${sessionScope.usuario.nombreRol}" /></div>
                    </div>
                </div>
                <p class="mb-1"><strong>Nombres:</strong> <c:out value="${sessionScope.usuario.nombres}" /></p>
                <p class="mb-1"><strong>Apellidos:</strong> <c:out value="${sessionScope.usuario.apellidos}" /></p>
                <p class="mb-1"><strong>DNI:</strong> <c:out value="${sessionScope.usuario.dni}" /></p>
                <p class="mb-1"><strong>Usuario:</strong> <c:out value="${sessionScope.usuario.usuario}" /></p>
                <p class="mb-0"><strong>Rol:</strong> <c:out value="${sessionScope.usuario.nombreRol}" /></p>
            </div>
        </div>
    </div>

    <div class="col-12 col-md-6">
        <div class="card shadow-sm">
            <div class="card-body">
                <h5 class="card-title">Cambiar mi contraseña</h5>
                <form method="post" action="${ctx}/perfil" data-cargando novalidate>
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">

                    <div class="mb-3">
                        <label class="form-label" for="passwordActual">Contraseña actual</label>
                        <input type="password" class="form-control" id="passwordActual" name="passwordActual" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="passwordNueva">Nueva contraseña</label>
                        <input type="password" class="form-control" id="passwordNueva" name="passwordNueva" required minlength="8"
                               title="Mínimo 8 caracteres, con al menos una letra y un número.">
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="passwordConfirmar">Confirmar nueva contraseña</label>
                        <input type="password" class="form-control" id="passwordConfirmar" name="passwordConfirmar" required minlength="8">
                    </div>

                    <button type="submit" class="btn btn-primary"><i class="fa-solid fa-lock me-1"></i>Actualizar contraseña</button>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>

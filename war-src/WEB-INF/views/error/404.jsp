<%-- Página de error: no usa menu.jspf porque puede mostrarse sin sesión iniciada. --%>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>

<div class="pagina-error">
    <div class="error-card">
        <div class="error-icono" aria-hidden="true">
            <i class="fa-solid fa-road"></i>
        </div>
        <div class="error-code">404</div>
        <h1>Página no encontrada</h1>
        <p>La página que buscas no existe o fue movida. Verifica la dirección o vuelve al inicio.</p>
        <a href="${ctx}/dashboard" class="btn btn-primary"><i class="fa-solid fa-house me-1"></i>Volver al inicio</a>
    </div>
</div>

</body>
</html>

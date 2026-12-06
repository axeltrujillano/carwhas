<%-- Página de error: no usa menu.jspf porque puede mostrarse sin sesión iniciada. --%>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>

<div class="pagina-error">
    <div class="error-card">
        <div class="error-icono" aria-hidden="true">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>
        <div class="error-code">500</div>
        <h1>Algo salió mal</h1>
        <p>Ocurrió un error inesperado. Intenta nuevamente en unos momentos.</p>
        <a href="${ctx}/dashboard" class="btn btn-primary"><i class="fa-solid fa-house me-1"></i>Volver al inicio</a>
    </div>
</div>

</body>
</html>

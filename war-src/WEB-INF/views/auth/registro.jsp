<%-- Registro público. Formulario urlencoded (NO multipart) con validación en JSP y en el servlet. --%>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>

<div class="auth-brand">
    <c:set var="brandCls" value="brand-publica" />
    <c:set var="brandHref" value="${ctx}/inicio" />
    <c:set var="brandSubtitulo" value="Lavado y detailing" />
    <%@ include file="/WEB-INF/views/layout/logo.jspf" %>
</div>

<style>
    .auth {
        --au-bg: #f5f7fa; --au-panel: #fff; --au-borde: #e5e9f0; --au-texto: #0f172a; --au-muted: #64748b;
        --au-primary: #0e7490; --au-primary-2: #0891b2;
        min-height: calc(100vh - 86px); background: var(--au-bg); color: var(--au-texto);
        display: flex; flex-direction: column;
    }
    .auth a { text-decoration: none; }
    .auth-nav { border-bottom: 1px solid var(--au-borde); background: #fff; padding: .65rem 0; }
    .auth-nav .btn { border-color: var(--au-borde); color: #475569; font-weight: 600; }
    .auth-nav .btn:hover { border-color: var(--au-primary); color: var(--au-primary); }
    .auth-cuerpo { flex: 1 1 auto; display: flex; align-items: stretch; }
    .auth-foto { position: relative; min-height: 420px; overflow: hidden; background: #0b1120; }
    .auth-foto img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; }
    .auth-foto::after {
        content: ''; position: absolute; inset: 0;
        background: linear-gradient(180deg, rgba(8,15,32,.1) 0%, rgba(8,15,32,.86) 100%);
    }
    .auth-foto-texto { position: relative; z-index: 1; margin-top: auto; padding: 36px; color: #fff; }
    .auth-foto-texto h2 { font-weight: 800; font-size: 2rem; }
    .auth-foto-texto p { color: rgba(255,255,255,.85); margin-bottom: 0; line-height: 1.6; }
    .auth-panel { display: flex; align-items: center; justify-content: center; padding: 48px 24px; }
    .auth-tarjeta {
        width: 100%; max-width: 640px; background: #fff; border: 1px solid var(--au-borde);
        border-radius: 22px; padding: 38px; box-shadow: 0 18px 44px rgba(15,23,42,.07);
    }
    .auth-tarjeta h1 { color: var(--au-texto); font-weight: 800; font-size: 2rem; margin-bottom: 8px; letter-spacing: -.02em; }
    .auth-tarjeta > p { color: var(--au-muted); margin-bottom: 26px; line-height: 1.6; }
    .auth .form-label { color: #334155; font-weight: 650; font-size: .88rem; margin-bottom: 5px; }
    .auth .form-control {
        background: #fff; border-color: #dde3ec; color: var(--au-texto); padding: 11px 13px; border-radius: 11px;
    }
    .auth .form-control:focus {
        background: #fff; border-color: var(--au-primary); box-shadow: 0 0 0 3px rgba(14,116,144,.13); color: var(--au-texto);
    }
    .auth .form-control::placeholder { color: #94a3b8; }
    .auth .btn-auth {
        background: linear-gradient(135deg, var(--au-primary), var(--au-primary-2)); border: 0; color: #fff; font-weight: 700;
        padding: 13px 18px; border-radius: 12px;
    }
    .auth .btn-auth:hover { filter: brightness(1.08); color: #fff; }
    .auth-pie { margin-top: 22px; color: var(--au-muted); font-size: .9rem; text-align: center; }
    .auth-pie a, .auth-ia a, .auth-ia button { color: var(--au-primary); font-weight: 650; }
    .auth-pie a:hover { color: var(--au-primary-2); text-decoration: underline; }
    .auth-ia { margin-top: 10px; text-align: center; color: var(--au-muted); font-size: .86rem; }
    .auth-ia button { border: 0; background: none; padding: 0; font: inherit; }
    .auth-ia button:hover { text-decoration: underline; }
    .auth-nota { color: var(--au-muted); font-size: .8rem; margin-top: 4px; }
    .auth-aviso {
        background: #eaf6f9; border: 1px solid #bfe3ec; border-radius: 12px; padding: 12px 16px;
        color: #155e75; font-size: .86rem; margin-bottom: 22px;
    }
    .auth-aviso a { color: var(--au-primary); font-weight: 700; }
    @media (min-width: 992px) { .auth-foto-texto { padding: 56px; } }
    @media (max-width: 991.98px) {
        .auth-foto { min-height: 260px; }
        .auth-panel { padding: 40px 20px; }
        .auth-tarjeta { padding: 28px 22px; }
    }
</style>

<div class="auth">
    <nav class="navbar auth-nav" aria-label="Navegación de registro">
        <div class="container d-flex justify-content-end">
            <a class="btn btn-outline-secondary btn-sm" href="${ctx}/inicio">
                <i class="fa-solid fa-arrow-left" aria-hidden="true"></i> Volver al inicio
            </a>
        </div>
    </nav>

    <div class="container-fluid auth-cuerpo">
        <div class="row g-0 w-100">
            <div class="col-lg-5 auth-foto">
                <img src="${ctx}/assets/img/generated/registro-carwash.jpg" alt="Profesional lavando un vehículo">
                <div class="auth-foto-texto">
                    <h2>Crea tu cuenta</h2>
                    <p>Regístrate para gestionar tus vehículos y reservas desde WashControl.</p>
                </div>
            </div>

            <div class="col-lg-7 auth-panel">
                <div class="auth-tarjeta">
                    <h1>Crear cuenta</h1>
                    <p>Completa tus datos para registrarte en el sistema.</p>

                    <div class="auth-aviso">
                        <i class="fa-solid fa-circle-info" aria-hidden="true"></i>
                        ¿Solo quieres reservar? <a href="${ctx}/reservar">Reserva primero</a>; tu cuenta se crea automáticamente al confirmar.
                    </div>

                    <form method="post" action="${ctx}/registro" id="formRegistro">
                        <input type="hidden" name="_csrf" value="${sessionScope.csrf}">

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label for="nombres" class="form-label">Nombres</label>
                                <input type="text" class="form-control" id="nombres" name="nombres"
                                       placeholder="Tus nombres" required autofocus autocomplete="given-name">
                            </div>
                            <div class="col-md-6">
                                <label for="apellidos" class="form-label">Apellidos</label>
                                <input type="text" class="form-control" id="apellidos" name="apellidos"
                                       placeholder="Tus apellidos" required autocomplete="family-name">
                            </div>
                            <div class="col-md-6">
                                <label for="dni" class="form-label">DNI</label>
                                <input type="text" class="form-control" id="dni" name="dni"
                                       placeholder="Número de documento" required autocomplete="off">
                            </div>
                            <div class="col-md-6">
                                <label for="celular" class="form-label">Celular</label>
                                <input type="tel" class="form-control" id="celular" name="celular"
                                       placeholder="Número de celular" required autocomplete="tel" inputmode="tel">
                            </div>
                            <div class="col-12">
                                <label for="email" class="form-label">Correo electrónico</label>
                                <input type="email" class="form-control" id="email" name="email"
                                       placeholder="nombre@ejemplo.com" required autocomplete="email">
                            </div>
                            <div class="col-md-6">
                                <label for="password" class="form-label">Contraseña</label>
                                <input type="password" class="form-control" id="password" name="password"
                                       placeholder="Mínimo 8 caracteres" required minlength="8" autocomplete="new-password">
                                <div class="auth-nota">Mínimo 8 caracteres, con al menos una letra y un número.</div>
                            </div>
                            <div class="col-md-6">
                                <label for="confirmar" class="form-label">Confirmar contraseña</label>
                                <input type="password" class="form-control" id="confirmar" name="confirmar"
                                       placeholder="Repite tu contraseña" required minlength="8" autocomplete="new-password">
                            </div>
                        </div>

                        <button type="submit" class="btn btn-auth w-100 mt-4" id="btnRegistro">
                            <i class="fa-solid fa-users" aria-hidden="true"></i> Crear cuenta
                        </button>
                    </form>

                    <p class="auth-pie">¿Ya tienes cuenta? <a href="${ctx}/login">Ingresa aquí</a>.</p>
                    <p class="auth-ia">¿Necesitas ayuda?
                        <button type="button" data-ia-open>Pregúntale a WashControl AI</button>
                    </p>
                </div>
            </div>
        </div>
    </div>
</div>

<c:if test="${not empty sessionScope.flashMsg}">
    <div id="flash" data-tipo="${sessionScope.flashTipo}" data-msg="${fn:escapeXml(sessionScope.flashMsg)}"></div>
    <c:remove var="flashMsg" scope="session" />
    <c:remove var="flashTipo" scope="session" />
</c:if>

<script src="${ctx}/assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="${ctx}/assets/libs/sweetalert2/sweetalert2.all.min.js"></script>
<script src="${ctx}/assets/js/app.js"></script>

<%@ include file="/WEB-INF/views/layout/chat-ia.jspf" %>
<script>
    (function () {
        var form = document.getElementById('formRegistro');
        var pass = document.getElementById('password');
        var conf = document.getElementById('confirmar');

        form.addEventListener('submit', function (evento) {
            if (pass.value.length < 8) {
                evento.preventDefault();
                window.Alerta.error('La contraseña debe tener al menos 8 caracteres.');
                pass.focus();
                return;
            }
            if (pass.value !== conf.value) {
                evento.preventDefault();
                window.Alerta.error('La contraseña y la confirmación no coinciden.');
                conf.focus();
                return;
            }
            document.getElementById('btnRegistro').disabled = true;
        });

        document.querySelectorAll('[data-ia-open]').forEach(function (boton) {
            boton.addEventListener('click', function () {
                var fab = document.getElementById('chat-ia-btn');
                if (fab) { fab.click(); }
            });
        });
    })();
</script>
</body>
</html>

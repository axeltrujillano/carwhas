/**
 * Calendario de reservas del dashboard.
 *
 * Modulo autocontenido (sin frameworks): consume /dashboard/api/calendario con Fetch,
 * dibuja mes / semana / dia y la lista de reservas del dia seleccionado. Solo pide al
 * servidor el rango visible, asi que navegar de mes no descarga el historial completo.
 *
 * Se recarga solo cuando el contenido del dashboard se reemplaza por navegacion SPA;
 * los listeners globales se instalan una unica vez y las tareas periodicas se apagan
 * cuando el calendario deja de estar en el DOM.
 */
(function () {
    "use strict";

    var contenedor = document.getElementById("dashboardCalendario");
    if (!contenedor) {
        return;
    }

    var MESES = ["enero", "febrero", "marzo", "abril", "mayo", "junio",
        "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre"];
    var DIAS = ["lunes", "martes", "miércoles", "jueves", "viernes", "sábado", "domingo"];
    var DIAS_CORTO = ["L", "M", "M", "J", "V", "S", "D"];
    var ESTADOS = ["Pendiente", "En proceso", "Finalizado", "Cancelado"];

    // Cada vez que el dashboard se vuelve a montar por SPA, la instancia anterior queda
    // retirada: sus listeners no deben seguir realizando peticiones ni pintar nodos viejos.
    var generacion = (window.__calendarioInstancia || 0) + 1;
    window.__calendarioInstancia = generacion;

    var hoyISO = contenedor.dataset.hoy || new Date().toISOString().slice(0, 10);
    var umbral = parseInt(contenedor.dataset.umbral || "5", 10) || 5;

    var estado = {
        vista: contenedor.dataset.vista || "mes",
        fecha: contenedor.dataset.fecha || hoyISO,
        anio: 0,
        mes: 0,
        filtros: { q: "", estado: "", servicio: "", empleado: "" },
        datos: null,
        control: null,
        temporizadorBusqueda: null,
        intervalo: null,
        generacion: 0
    };

    var ref = {
        titulo: document.getElementById("calTitulo"),
        resumen: document.getElementById("calResumen"),
        alerta: document.getElementById("calAlerta"),
        cargando: document.getElementById("calCargando"),
        grid: document.getElementById("calGrid"),
        lista: document.getElementById("calLista"),
        buscar: document.getElementById("calBuscar"),
        filtroEstado: document.getElementById("calEstado"),
        filtroServicio: document.getElementById("calServicio"),
        filtroEmpleado: document.getElementById("calEmpleado"),
        prev: document.getElementById("calPrev"),
        next: document.getElementById("calNext"),
        hoy: document.getElementById("calHoy")
    };

    // ---------------------------------------------------------------- utils ---

    function aISO(fecha) {
        var y = fecha.getFullYear();
        var m = String(fecha.getMonth() + 1).padStart(2, "0");
        var d = String(fecha.getDate()).padStart(2, "0");
        return y + "-" + m + "-" + d;
    }

    function deISO(iso) {
        var partes = String(iso || "").split("-");
        var fecha = new Date(Number(partes[0]), Number(partes[1]) - 1, Number(partes[2]));
        return isNaN(fecha.getTime()) ? new Date() : fecha;
    }

    function esc(valor) {
        return String(valor == null ? "" : valor)
            .replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;")
            .replace(/"/g, "&quot;").replace(/'/g, "&#39;")
            .replace(/\r/g, "").replace(/\n/g, "&#10;");
    }

    function capitalizar(texto) {
        return texto ? texto.charAt(0).toUpperCase() + texto.slice(1) : texto;
    }

    function fechaLarga(iso) {
        var fecha = deISO(iso);
        return capitalizar(DIAS[(fecha.getDay() + 6) % 7]) + ", " + fecha.getDate()
            + " de " + MESES[fecha.getMonth()] + " de " + fecha.getFullYear();
    }

    function fechaCorta(iso) {
        var fecha = deISO(iso);
        return fecha.getDate() + " " + MESES[fecha.getMonth()].slice(0, 3);
    }

    function lunesDe(fecha) {
        var copia = new Date(fecha.getFullYear(), fecha.getMonth(), fecha.getDate());
        copia.setDate(copia.getDate() - ((copia.getDay() + 6) % 7));
        return copia;
    }

    function mismoDia(a, b) {
        return a.slice(0, 10) === b.slice(0, 10);
    }

    function numero(valor) {
        var n = Number(valor);
        return isFinite(n) ? n : 0;
    }

    function agruparPorDia(reservas) {
        var grupos = {};
        (reservas || []).forEach(function (r) {
            var dia = String(r.fecha || "").slice(0, 10);
            if (!dia) { return; }
            if (!grupos[dia]) { grupos[dia] = []; }
            grupos[dia].push(r);
        });
        Object.keys(grupos).forEach(function (dia) {
            grupos[dia].sort(function (a, b) {
                var ha = String(a.hora || "").localeCompare(String(b.hora || ""));
                return ha !== 0 ? ha : numero(a.id) - numero(b.id);
            });
        });
        return grupos;
    }

    function tooltipDia(dia, reservas) {
        var lineas = [fechaLarga(dia) + " · " + reservas.length + " reserva(s)"];
        reservas.slice(0, 4).forEach(function (r) {
            lineas.push("• " + (r.hora || "--:--") + "  " + (r.cliente || "Cliente")
                + (r.placa && r.placa !== "—" ? " · " + r.placa : "") + "  [" + r.estado + "]");
        });
        if (reservas.length > 4) {
            lineas.push("+ " + (reservas.length - 4) + " reserva(s) más");
        }
        return lineas.join("\n");
    }

    // ------------------------------------------------------------- peticion ---

    function urlApi() {
        var params = new URLSearchParams();
        params.set("vista", estado.vista);
        params.set("mes", estado.anio + "-" + String(estado.mes + 1).padStart(2, "0"));
        params.set("fecha", estado.fecha);
        Object.keys(estado.filtros).forEach(function (clave) {
            if (estado.filtros[clave]) { params.set(clave, estado.filtros[clave]); }
        });
        return contenedor.dataset.endpoint + "?" + params.toString();
    }

    function cargar(silencioso) {
        if (estado.control) { estado.control.abort(); }
        estado.control = new AbortController();
        if (!silencioso && ref.cargando) { ref.cargando.hidden = false; }

        fetch(urlApi(), {
            method: "GET",
            credentials: "same-origin",
            cache: "no-store",
            signal: estado.control.signal,
            headers: { "Accept": "application/json" }
        }).then(function (respuesta) {
            if (!respuesta.ok) { throw new Error("HTTP " + respuesta.status); }
            return respuesta.json();
        }).then(function (datos) {
            if (!datos || datos.ok === false) { throw new Error(datos && datos.error || "respuesta inválida"); }
            estado.datos = datos;
            if (datos.hoy) { hoyISO = datos.hoy; }
            pintar();
        }).catch(function (error) {
            if (error && error.name === "AbortError") { return; }
            if (ref.cargando) { ref.cargando.hidden = true; }
            if (ref.lista) {
                ref.lista.innerHTML = '<div class="alert alert-danger mb-0 small">'
                    + 'No se pudo cargar el calendario. '
                    + '<button type="button" class="btn btn-sm btn-outline-danger ms-1" id="calReintentar">Reintentar</button>'
                    + '</div>';
                var boton = document.getElementById("calReintentar");
                if (boton) {
                    boton.addEventListener("click", function () { cargar(false); });
                }
            }
            console.error("Calendario del dashboard:", error);
        }).finally(function () {
            if (ref.cargando) { ref.cargando.hidden = true; }
        });
    }

    // --------------------------------------------------------------- pintar ---

    function pintar() {
        var datos = estado.datos;
        if (!datos) { return; }
        pintarTitulo(datos);
        pintarResumen(datos);
        pintarAlerta(datos);
        pintarGrid(datos);
        pintarLista(datos);
        marcarVistas();
    }

    function pintarTitulo(datos) {
        if (!ref.titulo) { return; }
        if (estado.vista === "dia") {
            ref.titulo.textContent = fechaLarga(estado.fecha);
        } else if (estado.vista === "semana") {
            var inicio = deISO(datos.desde || estado.fecha);
            var fin = deISO(datos.hasta || estado.fecha);
            ref.titulo.textContent = fechaCorta(aISO(inicio)) + " – " + fechaCorta(aISO(fin))
                + " de " + inicio.getFullYear();
        } else {
            ref.titulo.textContent = capitalizar(MESES[estado.mes]) + " de " + estado.anio;
        }
    }

    function pintarResumen(datos) {
        if (!ref.resumen) { return; }
        var r = datos.resumen || {};
        var datosChips = [
            { etiqueta: "Total", valor: numero(r.total), clase: "primary", icono: "fa-calendar-check" },
            { etiqueta: "Pendiente", valor: numero(r.pendientes), clase: "warning", icono: "fa-hourglass-half" },
            { etiqueta: "En proceso", valor: numero(r.enProceso), clase: "info", icono: "fa-gears" },
            { etiqueta: "Finalizado", valor: numero(r.finalizadas), clase: "success", icono: "fa-circle-check" },
            { etiqueta: "Cancelado", valor: numero(r.canceladas), clase: "danger", icono: "fa-ban" }
        ];
        var html = datosChips.map(function (chip) {
            return '<span class="cal-chip cal-chip--' + chip.clase + '">'
                + '<i class="fa-solid ' + chip.icono + '"></i>' + esc(chip.etiqueta)
                + '<strong>' + chip.valor + '</strong></span>';
        }).join("");
        html += '<span class="cal-chip cal-chip--ingresos"><i class="fa-solid fa-money-bill-wave"></i>'
            + 'Ingresos <strong>' + esc(datos.ingresosTexto || "S/ 0.00") + '</strong></span>';
        ref.resumen.innerHTML = html;
    }

    function pintarAlerta(datos) {
        if (!ref.alerta) { return; }
        var alertas = datos.alertas || [];
        if (!alertas.length) {
            ref.alerta.hidden = true;
            ref.alerta.textContent = "";
            return;
        }
        var texto = alertas.map(function (a) {
            return fechaCorta(a.fecha) + " (" + numero(a.total) + ")";
        }).join(" · ");
        ref.alerta.hidden = false;
        ref.alerta.innerHTML = '<i class="fa-solid fa-triangle-exclamation me-2"></i>'
            + '<strong>Días con alta demanda:</strong> ' + esc(texto)
            + ' <span class="text-muted">· umbral ' + numero(datos.umbralAlerta || umbral) + " reservas</span>";
    }

    function tarjetaReserva(r, compacta) {
        var clases = "cal-badge cal-badge--" + esc(r.estadoClase || "secondary");
        var detalles = [
            { icono: "fa-car-side", etiqueta: "Vehículo", valor: r.vehiculo },
            { icono: "fa-hashtag", etiqueta: "Placa", valor: r.placa },
            { icono: "fa-spray-can", etiqueta: "Servicio", valor: r.servicio }
        ];
        var html = '<article class="cal-reserva-item ' + (compacta ? 'cal-reserva-item--compacta' : '') + '">'
            + '<div class="cal-reserva-hora"><strong>' + esc(r.hora) + '</strong>'
            + '<span class="cal-reserva-punto cal-reserva-punto--' + esc(r.estadoClase || "secondary") + '"></span></div>'
            + '<div class="cal-reserva-cuerpo">'
            + '<div class="cal-reserva-cliente">' + esc(r.cliente) + '</div>'
            + '<div class="cal-reserva-meta">';
        detalles.forEach(function (d) {
            if (d.valor && d.valor !== "—") {
                html += '<span title="' + esc(d.etiqueta + ': ' + d.valor) + '">'
                    + '<i class="fa-solid ' + d.icono + '"></i>' + esc(d.valor) + '</span>';
            }
        });
        html += '</div></div>'
            + '<div class="cal-reserva-derecha"><span class="' + clases + '">' + esc(r.estado) + '</span>';
        if (!compacta) {
            html += '<button type="button" class="btn btn-sm btn-outline-primary cal-ver-detalle" '
                + 'data-id="' + esc(r.id) + '">Ver detalle</button>';
        }
        html += '</div></article>';
        return html;
    }

    function miniReserva(r) {
        return '<span class="cal-mini cal-mini--' + esc(r.estadoClase || "secondary") + '" '
            + 'title="' + esc(r.hora + " · " + r.cliente + " · " + r.estado) + '">'
            + '<span class="cal-mini-hora">' + esc(r.hora) + '</span> '
            + esc(r.cliente.split(" ")[0] || "Reserva") + '</span>';
    }

    function celdaDia(iso, reservas, fuera) {
        var clases = ["cal-dia"];
        if (fuera) { clases.push("cal-dia--fuera"); }
        if (mismoDia(iso, hoyISO)) { clases.push("cal-dia--hoy"); }
        if (mismoDia(iso, estado.fecha)) { clases.push("cal-dia--seleccionado"); }
        if (reservas.length) { clases.push("cal-dia--con-reservas"); }
        if (reservas.length >= umbral) { clases.push("cal-dia--cargado"); }

        var contenido = '<div class="cal-dia-cabecera">'
            + '<span class="cal-dia-numero">' + deISO(iso).getDate() + '</span>';
        if (reservas.length) {
            contenido += '<span class="cal-contador" title="' + reservas.length + ' reservas">'
                + reservas.length + '</span>';
        }
        contenido += '</div>';
        if (reservas.length) {
            contenido += '<div class="cal-mini-reservas">';
            reservas.slice(0, 3).forEach(function (r) { contenido += miniReserva(r); });
            if (reservas.length > 3) {
                contenido += '<span class="cal-mini-mas">+' + (reservas.length - 3) + ' más</span>';
            }
            contenido += '</div>';
        }
        return '<button type="button" class="' + clases.join(" ") + '" data-fecha="' + esc(iso) + '" '
            + 'data-tooltip="' + esc(tooltipDia(iso, reservas)) + '" '
            + 'aria-label="' + esc(fechaLarga(iso) + ", " + reservas.length + " reservas") + '">'
            + contenido + '</button>';
    }

    function pintarMes(datos, grupos) {
        var primero = new Date(estado.anio, estado.mes, 1);
        var inicio = lunesDe(primero);
        var html = '<div class="cal-semana-cabecera">'
            + DIAS_CORTO.map(function (d) { return '<span>' + d + '</span>'; }).join("") + '</div>';
        html += '<div class="cal-mes-grid">';
        for (var i = 0; i < 42; i++) {
            var fecha = new Date(inicio.getFullYear(), inicio.getMonth(), inicio.getDate() + i);
            var iso = aISO(fecha);
            html += celdaDia(iso, grupos[iso] || [], fecha.getMonth() !== estado.mes);
        }
        html += '</div>';
        return html;
    }

    function columnaSemana(iso, reservas) {
        var fecha = deISO(iso);
        var clases = ["cal-col-dia"];
        if (mismoDia(iso, hoyISO)) { clases.push("cal-col-dia--hoy"); }
        if (mismoDia(iso, estado.fecha)) { clases.push("cal-col-dia--seleccionado"); }
        var html = '<div class="' + clases.join(" ") + '" data-fecha="' + esc(iso) + '" role="button" tabindex="0" '
            + 'aria-label="' + esc(fechaLarga(iso)) + '">'
            + '<div class="cal-col-cabecera"><span class="cal-col-nombre">' + DIAS[(fecha.getDay() + 6) % 7]
            + '</span><span class="cal-col-numero">' + fecha.getDate() + '</span>'
            + (reservas.length ? '<span class="cal-contador">' + reservas.length + '</span>' : '')
            + '</div><div class="cal-col-reservas">';
        if (!reservas.length) {
            html += '<span class="cal-col-vacio">Sin reservas</span>';
        } else {
            reservas.forEach(function (r) {
                html += '<button type="button" class="cal-mini cal-mini--' + esc(r.estadoClase || "secondary")
                    + ' cal-mini--bloque" data-id="' + esc(r.id) + '">'
                    + '<span class="cal-mini-hora">' + esc(r.hora) + '</span> '
                    + esc(r.cliente) + '</button>';
            });
        }
        html += '</div></div>';
        return html;
    }

    function pintarSemana(datos, grupos) {
        var inicio = deISO(datos.desde || estado.fecha);
        var html = '<div class="cal-semana-grid">';
        for (var i = 0; i < 7; i++) {
            var fecha = new Date(inicio.getFullYear(), inicio.getMonth(), inicio.getDate() + i);
            var iso = aISO(fecha);
            html += columnaSemana(iso, grupos[iso] || []);
        }
        html += '</div>';
        return html;
    }

    function pintarDia(datos, grupos) {
        var reservas = grupos[estado.fecha] || [];
        var html = '<div class="cal-dia-actual">'
            + '<div class="cal-dia-actual-cabecera">'
            + '<span class="cal-dia-actual-numero">' + deISO(estado.fecha).getDate() + '</span>'
            + '<div><strong>' + capitalizar(DIAS[(deISO(estado.fecha).getDay() + 6) % 7]) + '</strong>'
            + '<span>' + capitalizar(MESES[deISO(estado.fecha).getMonth()]) + ' '
            + deISO(estado.fecha).getFullYear() + '</span></div>'
            + '<span class="badge badge-primary">' + reservas.length + ' reserva(s)</span>'
            + '</div><div class="cal-dia-actual-lista">';
        if (!reservas.length) {
            html += '<div class="empty-state py-4"><i class="fa-solid fa-mug-hot"></i>'
                + '<span class="empty-state-titulo">Sin reservas para este día</span>'
                + '<span class="empty-state-texto">Selecciona otra fecha o crea una reserva nueva.</span></div>';
        } else {
            reservas.forEach(function (r) { html += tarjetaReserva(r, false); });
        }
        html += '</div></div>';
        return html;
    }

    function pintarGrid(datos) {
        if (!ref.grid) { return; }
        var grupos = agruparPorDia(datos.reservas);
        var html;
        if (estado.vista === "semana") {
            html = pintarSemana(datos, grupos);
        } else if (estado.vista === "dia") {
            html = pintarDia(datos, grupos);
        } else {
            html = pintarMes(datos, grupos);
        }
        ref.grid.innerHTML = html;
        if (estado.vista === "mes") {
            var celdas = ref.grid.querySelectorAll(".cal-dia");
            celdas.forEach(function (celda, indice) {
                celda.style.setProperty("--i", Math.min(indice, 41));
            });
        }
    }

    function pintarLista(datos) {
        if (!ref.lista) { return; }
        var grupos = agruparPorDia(datos.reservas);
        var reservas = grupos[estado.fecha] || [];
        var html = '<div class="cal-lista-header">'
            + '<div><i class="fa-regular fa-calendar-check text-primary me-2"></i>'
            + '<strong>Reservas del ' + esc(fechaLarga(estado.fecha)) + '</strong>'
            + '<span class="cal-lista-count">' + reservas.length + '</span></div>'
            + '<a href="' + esc(contenedor.dataset.ctx || "") + '/reservas?nueva=1" '
            + 'class="btn btn-sm btn-primary"><i class="fa-solid fa-plus me-1"></i>Nueva reserva</a>'
            + '</div><div class="cal-lista-cuerpo">';
        if (!reservas.length) {
            html += '<div class="empty-state py-4"><i class="fa-solid fa-calendar-xmark"></i>'
                + '<span class="empty-state-titulo">No hay reservas en esta fecha</span>'
                + '<span class="empty-state-texto">Prueba con otra fecha o ajusta los filtros.</span></div>';
        } else {
            reservas.forEach(function (r) { html += tarjetaReserva(r, false); });
        }
        html += '</div>';
        ref.lista.innerHTML = html;
    }

    function marcarVistas() {
        document.querySelectorAll(".cal-vistas [data-vista]").forEach(function (boton) {
            var activo = boton.dataset.vista === estado.vista;
            boton.classList.toggle("active", activo);
            boton.classList.toggle("btn-primary", activo);
            boton.classList.toggle("btn-outline-primary", !activo);
        });
    }

    // -------------------------------------------------------------- detalle ---

    function buscarReserva(id) {
        var reservas = (estado.datos && estado.datos.reservas) || [];
        for (var i = 0; i < reservas.length; i++) {
            if (String(reservas[i].id) === String(id)) { return reservas[i]; }
        }
        return null;
    }

    function ponerTexto(id, valor) {
        var elemento = document.getElementById(id);
        if (elemento) { elemento.textContent = valor || "—"; }
    }

    function abrirDetalle(id) {
        var r = buscarReserva(id);
        if (!r || typeof bootstrap === "undefined") { return; }
        ponerTexto("calDetalleTitulo", "Reserva #" + r.id + " · " + r.cliente);
        ponerTexto("calDetalleSubtitulo", fechaLarga(r.fecha) + " · " + (r.hora || "--:--"));
        var badge = document.getElementById("calDetalleEstado");
        if (badge) {
            badge.className = "cal-badge cal-badge--" + (r.estadoClase || "secondary");
            badge.textContent = r.estado;
        }
        ponerTexto("calDetalleHora", r.hora);
        ponerTexto("calDetalleCliente", r.cliente);
        ponerTexto("calDetalleVehiculo", r.vehiculo);
        ponerTexto("calDetallePlaca", r.placa);
        ponerTexto("calDetalleServicio", r.servicio);
        ponerTexto("calDetalleEmpleado", r.empleado);
        ponerTexto("calDetalleMonto", r.montoTexto);
        ponerTexto("calDetalleSeguimiento", r.estadoServicio || r.estadoReserva);
        ponerTexto("calDetalleIndicaciones", r.indicaciones);
        var modal = document.getElementById("modalDetalleReservaCalendario");
        if (modal) { bootstrap.Modal.getOrCreateInstance(modal).show(); }
    }

    // ------------------------------------------------------------- eventos ---

    function seleccionar(iso) {
        var fecha = deISO(iso);
        if (estado.vista === "mes" && (fecha.getFullYear() !== estado.anio || fecha.getMonth() !== estado.mes)) {
            estado.anio = fecha.getFullYear();
            estado.mes = fecha.getMonth();
            estado.fecha = iso;
            cargar(false);
            return;
        }
        estado.fecha = iso;
        if (estado.vista === "semana") {
            var inicio = lunesDe(fecha);
            var fin = new Date(inicio.getFullYear(), inicio.getMonth(), inicio.getDate() + 6);
            estado.anio = fin.getFullYear();
            estado.mes = fin.getMonth();
        }
        pintar();
    }

    function mover(direccion) {
        if (estado.vista === "dia") {
            var fechaDia = deISO(estado.fecha);
            fechaDia.setDate(fechaDia.getDate() + direccion);
            estado.fecha = aISO(fechaDia);
            estado.anio = fechaDia.getFullYear();
            estado.mes = fechaDia.getMonth();
        } else if (estado.vista === "semana") {
            var fechaSemana = deISO(estado.fecha);
            fechaSemana.setDate(fechaSemana.getDate() + direccion * 7);
            estado.fecha = aISO(fechaSemana);
            estado.anio = fechaSemana.getFullYear();
            estado.mes = fechaSemana.getMonth();
        } else {
            var mes = estado.mes + direccion;
            var anio = estado.anio;
            if (mes < 0) { mes = 11; anio--; }
            if (mes > 11) { mes = 0; anio++; }
            estado.mes = mes;
            estado.anio = anio;
            var ultimoDia = new Date(anio, mes + 1, 0).getDate();
            var dia = Math.min(deISO(estado.fecha).getDate(), ultimoDia);
            estado.fecha = aISO(new Date(anio, mes, dia));
        }
        cargar(false);
    }

    function irHoy() {
        var fecha = deISO(hoyISO);
        estado.fecha = hoyISO;
        estado.anio = fecha.getFullYear();
        estado.mes = fecha.getMonth();
        cargar(false);
    }

    function inicializar() {
        var fechaInicial = deISO(contenedor.dataset.fecha || hoyISO);
        estado.anio = fechaInicial.getFullYear();
        estado.mes = fechaInicial.getMonth();

        if (ref.titulo) { ref.titulo.textContent = capitalizar(MESES[estado.mes]) + " de " + estado.anio; }

        document.querySelectorAll(".cal-vistas [data-vista]").forEach(function (boton) {
            boton.addEventListener("click", function () {
                if (estado.vista === boton.dataset.vista) { return; }
                estado.vista = boton.dataset.vista;
                marcarVistas();
                cargar(false);
            });
        });
        if (ref.prev) { ref.prev.addEventListener("click", function () { mover(-1); }); }
        if (ref.next) { ref.next.addEventListener("click", function () { mover(1); }); }
        if (ref.hoy) { ref.hoy.addEventListener("click", irHoy); }

        if (ref.buscar) {
            ref.buscar.addEventListener("input", function () {
                clearTimeout(estado.temporizadorBusqueda);
                estado.temporizadorBusqueda = setTimeout(function () {
                    estado.filtros.q = ref.buscar.value.trim();
                    cargar(false);
                }, 300);
            });
        }
        [["filtroEstado", "estado"], ["filtroServicio", "servicio"], ["filtroEmpleado", "empleado"]]
            .forEach(function (par) {
                var elemento = ref[par[0]];
                if (!elemento) { return; }
                elemento.addEventListener("change", function () {
                    estado.filtros[par[1]] = elemento.value;
                    cargar(false);
                });
            });

        if (ref.grid) {
            ref.grid.addEventListener("click", function (evento) {
                var botonDetalle = evento.target.closest("[data-id]");
                if (botonDetalle && botonDetalle.classList.contains("cal-mini--bloque")) {
                    abrirDetalle(botonDetalle.dataset.id);
                    return;
                }
                var dia = evento.target.closest("[data-fecha]");
                if (dia) { seleccionar(dia.dataset.fecha); }
            });
            ref.grid.addEventListener("keydown", function (evento) {
                if (evento.key !== "Enter" && evento.key !== " ") { return; }
                var columna = evento.target.closest(".cal-col-dia[data-fecha]");
                if (columna) {
                    evento.preventDefault();
                    seleccionar(columna.dataset.fecha);
                }
            });
        }
        if (ref.lista) {
            ref.lista.addEventListener("click", function (evento) {
                var boton = evento.target.closest(".cal-ver-detalle");
                if (boton) { abrirDetalle(boton.dataset.id); }
            });
        }

        // Auto-refresh: el calendario se pide de nuevo sin recargar la pagina cuando vuelve
        // el tab, cuando otra pestaña avisa de un cambio, o cada 30 segundos. Si el contenido
        // del dashboard ya no esta en el DOM (navegacion SPA), la tarea se apaga sola.
        if (!window.__calendarioGlobalConfigurado) {
            window.__calendarioGlobalConfigurado = true;
            document.addEventListener("visibilitychange", function () {
                if (!document.hidden) {
                    window.dispatchEvent(new Event("washcontrol:reservas-cambiadas"));
                }
            });
            window.addEventListener("focus", function () {
                window.dispatchEvent(new Event("washcontrol:reservas-cambiadas"));
            });
            window.addEventListener("storage", function (evento) {
                if (evento.key === "washcontrol:reservas-cambiadas") {
                    window.dispatchEvent(new Event("washcontrol:reservas-cambiadas"));
                }
            });
            document.addEventListener("submit", function (evento) {
                var form = evento.target;
                if (form instanceof HTMLFormElement && /\/reservas/.test(form.action)) {
                    try { sessionStorage.setItem("washcontrol:reservas-cambiadas", "1"); } catch (e) { /* modo privado */ }
                }
            }, true);
        }

        window.addEventListener("washcontrol:reservas-cambiadas", function () {
            if (generacion === window.__calendarioInstancia
                    && document.getElementById("dashboardCalendario")) {
                cargar(true);
            }
        });

        var pendiente = false;
        try { pendiente = sessionStorage.getItem("washcontrol:reservas-cambiadas") === "1"; } catch (e) { /* noop */ }
        if (pendiente) {
            try { sessionStorage.removeItem("washcontrol:reservas-cambiadas"); } catch (e) { /* noop */ }
        }

        cargar(false);

        estado.intervalo = setInterval(function () {
            if (generacion !== window.__calendarioInstancia
                    || !document.getElementById("dashboardCalendario")) {
                clearInterval(estado.intervalo);
                return;
            }
            if (!document.hidden) { cargar(true); }
        }, 30000);
    }

    inicializar();
})();

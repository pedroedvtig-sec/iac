(function () {
    'use strict';

    const CLASS_MAP = {
        'font-size':  'acc-font-size',
        'contrast':   'acc-contrast',
        'dark-theme': 'acc-dark',
        'grayscale':  'acc-grayscale'
    };

    /* Temas que se excluem mutuamente */
    const EXCLUSIVE = ['contrast', 'dark-theme', 'grayscale'];

    const WIDGET_HTML = `
<div id="accessibility-widget" role="region" aria-label="Acessibilidade">
    <button id="accessibility-toggle"
            aria-label="Abrir opções de acessibilidade"
            aria-expanded="false"
            aria-controls="accessibility-panel"
            title="Acessibilidade">
        ♿
    </button>
    <div id="accessibility-panel"
         role="dialog"
         aria-label="Painel de acessibilidade"
         hidden>
        <h3>Acessibilidade</h3>
        <div class="acc-options">
            <button class="acc-btn" data-action="font-size" aria-pressed="false">
                <span class="acc-icon" aria-hidden="true">A+</span>
                <span class="acc-label">Texto Maior</span>
            </button>
            <button class="acc-btn" data-action="contrast" aria-pressed="false">
                <span class="acc-icon" aria-hidden="true">◑</span>
                <span class="acc-label">Alto Contraste</span>
            </button>
            <button class="acc-btn" data-action="dark-theme" aria-pressed="false">
                <span class="acc-icon" aria-hidden="true">🌙</span>
                <span class="acc-label">Tema Escuro</span>
            </button>
            <button class="acc-btn" data-action="grayscale" aria-pressed="false">
                <span class="acc-icon" aria-hidden="true">◐</span>
                <span class="acc-label">Escala de Cinza</span>
            </button>
        </div>
        <button id="accessibility-reset">↺ Redefinir</button>
    </div>
</div>`;

    document.body.insertAdjacentHTML('beforeend', WIDGET_HTML);

    const html      = document.documentElement;
    const panel     = document.getElementById('accessibility-panel');
    const toggle    = document.getElementById('accessibility-toggle');
    const resetBtn  = document.getElementById('accessibility-reset');
    const buttons   = document.querySelectorAll('.acc-btn');

    /* ---- Persistência ---- */
    function savePrefs() {
        const prefs = {};
        buttons.forEach(btn => {
            prefs[btn.dataset.action] = btn.getAttribute('aria-pressed') === 'true';
        });
        localStorage.setItem('iac-acc-prefs', JSON.stringify(prefs));
    }

    function loadPrefs() {
        let prefs;
        try { prefs = JSON.parse(localStorage.getItem('iac-acc-prefs') || '{}'); }
        catch (e) { prefs = {}; }

        Object.entries(prefs).forEach(([action, active]) => {
            if (!active || !CLASS_MAP[action]) return;
            html.classList.add(CLASS_MAP[action]);
            const btn = document.querySelector(`[data-action="${action}"]`);
            if (btn) btn.setAttribute('aria-pressed', 'true');
        });
    }

    /* ---- Painel ---- */
    function openPanel() {
        panel.hidden = false;
        toggle.setAttribute('aria-expanded', 'true');
        panel.querySelector('.acc-btn').focus();
    }

    function closePanel() {
        panel.hidden = true;
        toggle.setAttribute('aria-expanded', 'false');
    }

    toggle.addEventListener('click', function () {
        panel.hidden ? openPanel() : closePanel();
    });

    /* ---- Botões de função ---- */
    buttons.forEach(function (btn) {
        btn.addEventListener('click', function () {
            const action  = this.dataset.action;
            const cssClass = CLASS_MAP[action];
            const isActive = this.getAttribute('aria-pressed') === 'true';

            /* Se clicar em um dos exclusivos e ele não estava ativo,
               desativa os outros exclusivos primeiro */
            if (EXCLUSIVE.includes(action) && !isActive) {
                EXCLUSIVE.forEach(function (other) {
                    if (other === action) return;
                    html.classList.remove(CLASS_MAP[other]);
                    const otherBtn = document.querySelector(`[data-action="${other}"]`);
                    if (otherBtn) otherBtn.setAttribute('aria-pressed', 'false');
                });
            }

            if (isActive) {
                html.classList.remove(cssClass);
                this.setAttribute('aria-pressed', 'false');
            } else {
                html.classList.add(cssClass);
                this.setAttribute('aria-pressed', 'true');
            }

            savePrefs();
        });
    });

    /* ---- Redefinir ---- */
    resetBtn.addEventListener('click', function () {
        Object.values(CLASS_MAP).forEach(cls => html.classList.remove(cls));
        buttons.forEach(btn => btn.setAttribute('aria-pressed', 'false'));
        localStorage.removeItem('iac-acc-prefs');
    });

    /* ---- Fechar ao clicar fora ---- */
    document.addEventListener('click', function (e) {
        if (!document.getElementById('accessibility-widget').contains(e.target)) {
            closePanel();
        }
    });

    /* ---- Fechar com Escape / navegar com Tab ---- */
    document.addEventListener('keydown', function (e) {
        if (!panel.hidden && e.key === 'Escape') {
            closePanel();
            toggle.focus();
        }
    });

    loadPrefs();
})();

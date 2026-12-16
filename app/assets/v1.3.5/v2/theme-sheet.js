import { CARD_FINISHES, getCardFinish, setCardFinish, applyCardFinish } from './wallet-card.js?v=11';
import { escapeHtml } from '../utils.js?v=0.0.52';

const ACCENT_KEY = 'faoxima.theme.accent';
const ACCENTS = [
    { id: 'white', label: 'سفید', swatch: 'bg-on-surface' },
    { id: 'night', label: 'شب', swatch: 'bg-primary' },
    { id: 'aqua', label: 'آبی', swatch: 'bg-secondary' },
    { id: 'emerald', label: 'زمرد', swatch: 'bg-success' },
    { id: 'sunset', label: 'غروب', swatch: 'bg-warning' },
];
const CARD_SWATCHES = {
    diamond: 'bg-gradient-to-br from-on-surface to-outline',
    ruby: 'bg-gradient-to-br from-error to-ruby-card',
    emerald: 'bg-gradient-to-br from-success to-success-container',
    amethyst: 'bg-gradient-to-br from-secondary to-primary-container',
    sapphire: 'bg-gradient-to-br from-primary to-background',
};

// Per-user local preview preference. Global admin branding in shopSetting is never mutated.
function getAccent() {
    try {
        const saved = localStorage.getItem(ACCENT_KEY);
        if (ACCENTS.some((a) => a.id === saved)) return saved;
    } catch (_) { }
    return 'night';
}

function setAccent(id) {
    const safe = ACCENTS.some((a) => a.id === id) ? id : 'night';
    try { localStorage.setItem(ACCENT_KEY, safe); } catch (_) { }
    applyAccent(safe);
    return safe;
}

function applyAccent(id) {
    try { document.documentElement.dataset.fxAccent = id; } catch (_) { }
    const chrome = id === 'white' ? '#f5f6f8' : '#0a0a14';
    try {
        const meta = document.querySelector('meta[name="theme-color"]');
        if (meta) meta.setAttribute('content', chrome);
        const w = window.Telegram && window.Telegram.WebApp;
        if (w) {
            if (typeof w.setHeaderColor === 'function') w.setHeaderColor(chrome);
            if (typeof w.setBackgroundColor === 'function') w.setBackgroundColor(chrome);
        }
    } catch (_) { }
}

function checkIconHtml() {
    return '<span class="material-symbols-outlined text-title-sm bg-background text-on-surface rounded-full" style="font-size:12px;padding:2px">check</span>';
}

export function applySavedAccent() {
    const accent = getAccent();
    applyAccent(accent);
    return accent;
}

function prefersReducedMotion() {
    try { return window.matchMedia('(prefers-reduced-motion: reduce)').matches; } catch (_) { return false; }
}

let activeSheet = null;

function finishClose(state) {
    if (state.finished) return;
    state.finished = true;
    if (state.closeTimer) clearTimeout(state.closeTimer);
    state.overlay.remove();
    document.removeEventListener('keydown', state.onKeydown);
    if (activeSheet === state) {
        activeSheet = null;
        document.body.style.overflow = state.prevOverflow;
        try { state.opener && state.opener.focus(); } catch (_) { }
    }
}

function closeSheet(immediate = false) {
    const state = activeSheet;
    if (!state) return;
    if (state.closing) {
        if (immediate) finishClose(state);
        return;
    }
    state.closing = true;
    state.overlay.classList.remove('is-open');
    state.overlay.classList.add('is-closing');
    if (immediate || prefersReducedMotion()) {
        finishClose(state);
        return;
    }
    state.closeTimer = setTimeout(() => finishClose(state), 280);
}

function accentSwatchClass(id, active) {
    const conf = ACCENTS.find((a) => a.id === id);
    return `w-11 h-11 rounded-md ${conf ? conf.swatch : 'bg-primary'} border-2 ${active ? 'border-on-primary ring-2 ring-primary' : 'border-outline-variant'}`;
}

// Literal white and ice gradients keep their meaning in light mode, where the
// on-surface token turns dark.
function swatchStyle(id) {
    if (id === 'white') return 'background:#ffffff';
    if (id === 'diamond') return 'background:linear-gradient(135deg,#F4F2FA,#6E658A)';
    return '';
}

function cardSwatchClass(id, active) {
    return `w-11 h-11 rounded-full ${CARD_SWATCHES[id] || CARD_SWATCHES.ruby} border-2 ${active ? 'border-on-primary ring-2 ring-ruby-card' : 'border-outline-variant'}`;
}

function labelClass(active) {
    return `font-label text-label-md ${active ? 'text-on-surface' : 'text-on-surface-variant'}`;
}

export function openThemeSheet({ isAdmin = false } = {}) {
    closeSheet(true);
    const opener = document.activeElement;
    const finish = getCardFinish();
    const accent = getAccent();

    const overlay = document.createElement('div');
    overlay.className = 'v2-theme-overlay';
    overlay.setAttribute('role', 'presentation');
    overlay.style.cssText = 'position:fixed;inset:0;z-index:60;display:flex;align-items:flex-end;justify-content:center;background:rgba(5,4,10,.55);backdrop-filter:blur(8px);-webkit-backdrop-filter:blur(8px);';
    overlay.innerHTML = `
        <section aria-label="ظاهر برنامه" role="dialog" aria-modal="true" aria-labelledby="themeSheetTitle" class="v2-theme-sheet w-full bg-surface-container border-t border-outline-variant rounded-t-2xl px-gutter-lg pt-gutter-md pb-gutter-xl shadow-2xl flex flex-col gap-gutter-md" style="max-width:420px;max-height:calc(100dvh - 32px);overflow-y:auto;">
            <div class="w-10 h-1 rounded-full bg-outline mx-auto"></div>

            <header class="flex items-start justify-between gap-gutter-md">
                <div class="flex flex-col items-start text-right gap-gutter-xs">
                    <h1 id="themeSheetTitle" class="font-headline text-headline-md text-on-surface">ظاهر برنامه</h1>
                    <p class="font-body text-body-sm text-on-surface-variant">هر کدام را بزنی همان لحظه عوض می‌شود</p>
                </div>
                <button type="button" data-close aria-label="بستن" class="w-10 h-10 shrink-0 rounded-full bg-surface-container-high border border-outline-variant text-on-surface flex items-center justify-center active:scale-95 transition-transform">
                    <span class="material-symbols-outlined text-title-md">close</span>
                </button>
            </header>

            <div class="flex flex-col gap-gutter-sm">
                <h2 class="font-title text-title-sm text-on-surface">رنگ برنامه</h2>
                <div class="grid grid-cols-5 gap-gutter-sm">
                    ${ACCENTS.map((a) => {
                        const active = a.id === accent;
                        return `<button type="button" data-theme="${a.id}" class="theme-opt flex flex-col items-center gap-gutter-xs" aria-pressed="${active}">
                            <span class="${accentSwatchClass(a.id, active)} flex items-center justify-center" style="${swatchStyle(a.id)}">${active ? checkIconHtml() : ''}</span>
                            <span class="${labelClass(active)}">${a.label}</span>
                        </button>`;
                    }).join('')}
                </div>
            </div>

            <div class="flex flex-col gap-gutter-sm">
                <h2 class="font-title text-title-sm text-on-surface">رنگ کارت کیف پول</h2>
                <div class="grid grid-cols-5 gap-gutter-sm">
                    ${CARD_FINISHES.map((f) => {
                        const active = f.id === finish;
                        return `<button type="button" data-card="${f.id}" class="card-opt flex flex-col items-center gap-gutter-xs" aria-pressed="${active}">
                            <span class="${cardSwatchClass(f.id, active)}" style="${swatchStyle(f.id)}"></span>
                            <span class="${labelClass(active)}">${f.label}</span>
                        </button>`;
                    }).join('')}
                </div>
            </div>

            <button type="button" data-close class="w-full py-gutter-md px-gutter-lg rounded-md bg-surface-container-high border border-outline-variant text-on-surface text-center font-label text-label-lg hover:bg-surface-container-highest transition-colors duration-state-change">
                <span class="font-label text-label-lg">بستن</span>
            </button>
        </section>
    `;

    const host = document.getElementById('app') || document.body;
    const prevOverflow = document.body.style.overflow;
    document.body.style.overflow = 'hidden';
    host.appendChild(overlay);
    void overlay.offsetWidth;
    overlay.classList.add('is-open');

    const onKeydown = (event) => {
        if (event.key === 'Escape') {
            event.preventDefault();
            closeSheet();
        }
    };
    document.addEventListener('keydown', onKeydown);
    const state = { overlay, opener, onKeydown, prevOverflow, closing: false, finished: false, closeTimer: null };
    activeSheet = state;

    overlay.querySelectorAll('[data-theme]').forEach((button) => {
        button.addEventListener('click', () => {
            const id = setAccent(button.dataset.theme);
            overlay.querySelectorAll('.theme-opt').forEach((b) => {
                const active = b.dataset.theme === id;
                b.setAttribute('aria-pressed', String(active));
                const swatch = b.querySelector('span:first-child');
                const label = b.querySelector('span:last-child');
                if (swatch) {
                    swatch.className = `${accentSwatchClass(b.dataset.theme, active)} flex items-center justify-center`;
                    swatch.innerHTML = active ? checkIconHtml() : '';
                }
                if (label) label.className = labelClass(active);
            });
            try { window.Telegram?.WebApp?.HapticFeedback?.selectionChanged?.(); } catch (_) { }
        });
    });

    overlay.querySelectorAll('[data-card]').forEach((button) => {
        button.addEventListener('click', () => {
            const id = setCardFinish(button.dataset.card);
            overlay.querySelectorAll('.card-opt').forEach((b) => {
                const active = b.dataset.card === id;
                b.setAttribute('aria-pressed', String(active));
                const swatch = b.querySelector('span:first-child');
                const label = b.querySelector('span:last-child');
                if (swatch) swatch.className = cardSwatchClass(b.dataset.card, active);
                if (label) label.className = labelClass(active);
            });
            document.querySelectorAll('.wallet-card-3d').forEach((card) => {
                card.dataset.finish = id;
            });
            applyCardFinish(id);
            try { window.Telegram?.WebApp?.HapticFeedback?.selectionChanged?.(); } catch (_) { }
        });
    });

    overlay.querySelectorAll('[data-close]').forEach((el) => {
        el.addEventListener('click', () => closeSheet());
    });
    overlay.addEventListener('click', (event) => {
        if (event.target === overlay) closeSheet();
    });

    try { overlay.querySelector('[data-close]')?.focus(); } catch (_) { }
}

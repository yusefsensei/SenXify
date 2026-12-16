import { escapeHtml } from '../utils.js?v=0.0.52';
import { displayName, telegramUser } from './profile.js?v=1';
import { CRYSTAL_DEEP, CRYSTAL_MID, CRYSTAL_NEAR } from './wallet-card-art.js?v=1';

export const CARD_FINISHES = [
    { id: 'diamond', label: 'الماس', swatch: 'linear-gradient(135deg,#F4F2FA,#6E658A)' },
    { id: 'ruby', label: 'یاقوت سرخ', swatch: 'linear-gradient(135deg,#DC2626,#9F1239)' },
    { id: 'emerald', label: 'زمرد', swatch: 'linear-gradient(135deg,#059669,#064E3B)' },
    { id: 'amethyst', label: 'آمتیست', swatch: 'linear-gradient(135deg,#A78BFA,#2E1065)' },
    { id: 'sapphire', label: 'یاقوت کبود', swatch: 'linear-gradient(135deg,#7C3AED,#09080F)' },
];

export const FINISH_KEY = 'faoxima.card.finish';
const DEFAULT_FINISH = 'ruby';

export function getCardFinish() {
    try {
        const saved = localStorage.getItem(FINISH_KEY);
        if (CARD_FINISHES.some((f) => f.id === saved)) return saved;
    } catch (_) { }
    return DEFAULT_FINISH;
}

export function setCardFinish(id) {
    if (!CARD_FINISHES.some((f) => f.id === id)) return DEFAULT_FINISH;
    try { localStorage.setItem(FINISH_KEY, id); } catch (_) { }
    return id;
}

const V_LOGO = `
    <svg class="wc-vlogo" viewBox="0 0 64 54" aria-hidden="true" focusable="false">
        <path class="wc-v-base" d="M3 3h17l12 34L44 3h17L40 51H24Z"/>
        <path class="wc-v-light" d="M3 3h17l6 17-5 14L3 3Z"/>
        <path class="wc-v-shade" d="M44 3h17L40 51l-8-14Z"/>
        <path class="wc-v-glint" d="M4.5 5.5h14l1.4 4H6.2Z"/>
    </svg>`;

function balanceHtml(value) {
    return `<span class="wc-balance-number">${value.toLocaleString('fa-IR')}</span> <span class="wc-balance-unit">تومان</span>`;
}

function cardDepthHtml() {
    let html = '';
    for (let i = 1; i <= 8; i += 1) html += `<span class="wc-slab" style="--d:${i}"></span>`;
    return html;
}

export function walletCardHtml({ finish } = {}) {
    const active = CARD_FINISHES.some((f) => f.id === finish) ? finish : getCardFinish();
    const label = CARD_FINISHES.find((f) => f.id === active)?.label || 'یاقوت سرخ';
    const name = displayName();
    const id = String(telegramUser()?.id || '');
    const last4 = id ? id.slice(-4).padStart(4, '0') : '3585';
    let balance = 0;
    try {
        const cached = JSON.parse(sessionStorage.getItem('faoxima_user_info') || 'null');
        if (cached && Number.isFinite(Number(cached.balance))) balance = Math.max(0, Math.round(Number(cached.balance)));
    } catch (_) { }
    return `
        <div id="walletCard3D" class="wallet-card-3d" role="group" aria-label="کارت کیف پول ${escapeHtml(label)}" data-finish="${escapeHtml(active)}" data-balance="${balance}">
            <div class="wc-shadow" aria-hidden="true"></div>
            <div class="wc-depth" aria-hidden="true">${cardDepthHtml()}</div>
            <div class="wc-face" aria-hidden="true">
                <div class="wc-light"></div>
                ${CRYSTAL_DEEP}
                ${CRYSTAL_MID}
                ${CRYSTAL_NEAR}
                <div class="wc-vignette"></div>
                <div class="wc-sheen"></div>
                <div class="wc-rim"></div>
            </div>
            <div class="wc-ui">
                <div class="wc-top">
                    <div class="wc-mark">
                        <span class="wc-vmark">${V_LOGO}</span>
                        <span class="wc-chip" aria-hidden="true"></span>
                    </div>
                    <div class="wc-owner">
                        <span class="wc-owner-brand" dir="ltr">SHADOW V2RAY</span>
                        <span class="wallet-card-name wc-owner-name" dir="auto">${escapeHtml(name)}</span>
                    </div>
                </div>
                <div class="wc-bottom">
                    <div class="wc-balance-wrap">
                        <span class="wc-balance-label">موجودی کیف پول</span>
                        <span class="wallet-card-balance wc-balance">${balanceHtml(balance)}</span>
                    </div>
                    <div class="wc-last4-wrap">
                        <span class="wallet-card-last4 wallet-card-code wc-last4" dir="ltr">${escapeHtml(last4)} ****</span>
                        <span class="wc-vmark wc-vmark-sm">${V_LOGO}</span>
                    </div>
                </div>
            </div>
        </div>
    `;
}

export function updateWalletCard({ name, last4, balance } = {}) {
    document.querySelectorAll('.wallet-card-3d').forEach((card) => {
        if (name != null) {
            const el = card.querySelector('.wallet-card-name');
            if (el) el.textContent = String(name);
        }
        if (last4 != null) {
            const el = card.querySelector('.wallet-card-last4');
            if (el) el.textContent = `${String(last4)} ****`;
        }
        if (balance != null && Number.isFinite(Number(balance))) {
            const value = Math.max(0, Math.round(Number(balance)));
            const el = card.querySelector('.wallet-card-balance');
            if (el) el.innerHTML = balanceHtml(value);
            card.dataset.balance = String(value);
        }
    });
}

export function bindWalletCard(scope) {
    (scope || document).querySelectorAll('.wallet-card-3d').forEach((card) => {
        if (card.dataset.tiltBound === '1') return;
        card.dataset.tiltBound = '1';

        let reduced = false;
        try { reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches; } catch (_) { }
        if (reduced) return;

        const MAX_TILT = 13;
        const cur = { x: 0, y: 0, px: 0, py: 0, lift: 0 };
        const tgt = { x: 0, y: 0, px: 0, py: 0, lift: 0 };
        let raf = 0;

        const paint = () => {
            card.style.setProperty('--ry', `${(cur.x * MAX_TILT).toFixed(2)}deg`);
            card.style.setProperty('--rx', `${(-cur.y * MAX_TILT).toFixed(2)}deg`);
            card.style.setProperty('--sc', (1 + cur.lift * 0.026).toFixed(4));
            card.style.setProperty('--px', cur.px.toFixed(3));
            card.style.setProperty('--py', cur.py.toFixed(3));
        };

        const tick = () => {
            let moving = false;
            for (const key of ['x', 'y', 'px', 'py', 'lift']) {
                const delta = tgt[key] - cur[key];
                if (Math.abs(delta) > 0.001) {
                    cur[key] += delta * 0.16;
                    moving = true;
                } else {
                    cur[key] = tgt[key];
                }
            }
            paint();
            if (moving) {
                raf = requestAnimationFrame(tick);
            } else {
                raf = 0;
                if (tgt.lift === 0) card.classList.remove('is-live');
            }
        };

        const kick = () => {
            if (!raf) raf = requestAnimationFrame(tick);
        };

        const aim = (event) => {
            const rect = card.getBoundingClientRect();
            const w = card.offsetWidth || rect.width;
            const h = card.offsetHeight || rect.height;
            if (!w || !h) return;
            const cx = rect.left + rect.width / 2;
            const cy = rect.top + rect.height / 2;
            const nx = Math.max(-0.5, Math.min(0.5, (event.clientX - cx) / w));
            const ny = Math.max(-0.5, Math.min(0.5, (event.clientY - cy) / h));
            tgt.x = nx * 2;
            tgt.y = ny * 2;
            tgt.px = tgt.x;
            tgt.py = tgt.y;
            tgt.lift = 1;
            card.classList.add('is-live');
            kick();
        };

        const rest = () => {
            tgt.x = 0;
            tgt.y = 0;
            tgt.px = 0;
            tgt.py = 0;
            tgt.lift = 0;
            card.classList.remove('is-pressed');
            kick();
        };

        card.addEventListener('pointerenter', (event) => {
            if (event.pointerType === 'touch') return;
            aim(event);
        });
        card.addEventListener('pointermove', (event) => {
            aim(event);
        });
        card.addEventListener('pointerleave', rest);
        card.addEventListener('pointerdown', (event) => {
            card.classList.add('is-pressed');
            if (event.pointerType === 'touch') aim(event);
        });
        card.addEventListener('pointerup', (event) => {
            card.classList.remove('is-pressed');
            if (event.pointerType === 'touch') rest();
        });
        card.addEventListener('pointercancel', rest);
    });
}

export function applyCardFinish(finish, scope) {
    const active = CARD_FINISHES.some((f) => f.id === finish) ? finish : getCardFinish();
    const label = CARD_FINISHES.find((f) => f.id === active)?.label || '';
    (scope || document).querySelectorAll('.wallet-card-3d').forEach((card) => {
        card.dataset.finish = active;
        card.setAttribute('aria-label', `کارت کیف پول ${label}`);
    });
}

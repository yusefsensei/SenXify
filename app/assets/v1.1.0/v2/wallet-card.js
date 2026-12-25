import { escapeHtml } from '../utils.js?v=0.0.52';
import { displayName, telegramUser } from './profile.js?v=2';
import { CRYSTAL_DEEP, CRYSTAL_MID, CRYSTAL_NEAR } from './wallet-card-art.js?v=1';

export const CARD_FINISHES = [
    { id: 'diamond', label: 'الماس', swatch: 'linear-gradient(135deg,#F4F2FA,#6E658A)' },
    { id: 'ruby', label: 'یاقوت سرخ', swatch: 'linear-gradient(135deg,#DC2626,#9F1239)' },
    { id: 'emerald', label: 'زمرد', swatch: 'linear-gradient(135deg,#059669,#064E3B)' },
    { id: 'amethyst', label: 'آمتیست', swatch: 'linear-gradient(135deg,#A78BFA,#2E1065)' },
    { id: 'sapphire', label: 'یاقوت کبود', swatch: 'linear-gradient(135deg,#7C3AED,#09080F)' },
];

export const FINISH_KEY = 'senxify.card.finish';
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

const SX_LOGO = `
    <svg class="wc-vlogo" viewBox="0 0 64 52" aria-hidden="true" focusable="false">
        <defs>
            <linearGradient id="sxCardFoil" x1="0%" y1="0%" x2="100%" y2="100%">
                <stop offset="0%" stop-color="#ffffff" stop-opacity="0.98"/>
                <stop offset="48%" stop-color="var(--wc-foil-a, #f5f3ff)"/>
                <stop offset="100%" stop-color="var(--wc-accent, #c4b5fd)"/>
            </linearGradient>
            <linearGradient id="sxSlashFoil" x1="0%" y1="0%" x2="0%" y2="100%">
                <stop offset="0%" stop-color="#ffffff"/>
                <stop offset="100%" stop-color="var(--wc-foil-b, #ddd6fe)" stop-opacity="0.82"/>
            </linearGradient>
        </defs>
        <path class="wc-sx-s" fill="url(#sxCardFoil)" d="M24.2 5C14.8 5 8.4 9.6 8.4 16.9c0 6.8 5.2 9.7 13.5 11.5 5.9 1.3 8.1 2.4 8.1 5 0 2.8-2.9 4.5-7.4 4.5-5 0-8.8-1.8-11.8-4.7L4.4 39.8C8.6 44.6 14.9 47.6 23.6 47.6c10.1 0 16.9-5 16.9-12.7 0-7.1-5.4-10.2-14-12.1-5.6-1.2-7.8-2.3-7.8-4.6 0-2.3 2.5-3.9 6.6-3.9 4.1 0 7.4 1.4 10.2 3.9l6.4-6.2C37.2 7.5 31.3 5 24.2 5Z"/>
        <path class="wc-sx-slash" fill="url(#sxSlashFoil)" d="M47.8 9.2h9.4L44.8 45.8h-9.4L47.8 9.2Z"/>
        <path class="wc-v-glint" d="M14.5 9.8c3.2-1.7 7.1-2.5 11.1-2.3l-1.3 2.2c-3.4-.1-6.5.5-9 1.9l-.8-1.8Z"/>
    </svg>`;

const NFC_WAVE = `
    <svg class="wc-nfc" viewBox="0 0 20 20" fill="none" aria-hidden="true" focusable="false">
        <path d="M6.8 6.4a5.2 5.2 0 0 1 0 7.2" stroke="currentColor" stroke-width="1.45" stroke-linecap="round" opacity="0.55"/>
        <path d="M10.1 4.1a8.5 8.5 0 0 1 0 11.8" stroke="currentColor" stroke-width="1.45" stroke-linecap="round" opacity="0.72"/>
        <path d="M13.4 2a11.6 11.6 0 0 1 0 16" stroke="currentColor" stroke-width="1.45" stroke-linecap="round" opacity="0.9"/>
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
        const cached = JSON.parse(sessionStorage.getItem('senxify_user_info') || 'null');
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
                <div class="wc-holo"></div>
                <div class="wc-vignette"></div>
                <div class="wc-sheen"></div>
                <div class="wc-rim"></div>
            </div>
            <div class="wc-ui">
                <div class="wc-top">
                    <div class="wc-mark">
                        <span class="wc-vmark">${SX_LOGO}</span>
                        <div class="wc-chip-row">
                            <span class="wc-chip" aria-hidden="true"></span>
                            ${NFC_WAVE}
                        </div>
                    </div>
                    <div class="wc-owner">
                        <span class="wc-owner-brand" dir="ltr">SENXIFY</span>
                        <span class="wallet-card-name wc-owner-name" dir="auto">${escapeHtml(name)}</span>
                    </div>
                </div>
                <div class="wc-bottom">
                    <div class="wc-balance-wrap">
                        <span class="wc-balance-label">موجودی کیف پول</span>
                        <span class="wallet-card-balance wc-balance">${balanceHtml(balance)}</span>
                    </div>
                    <div class="wc-last4-wrap">
                        <span class="wallet-card-last4 wallet-card-code wc-last4" dir="ltr">${escapeHtml(last4)} ••••</span>
                        <span class="wc-vmark wc-vmark-sm">${SX_LOGO}</span>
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

        const MAX_TILT = 21;
        const cur = { x: 0, y: 0, px: 0, py: 0, lift: 0 };
        const tgt = { x: 0, y: 0, px: 0, py: 0, lift: 0 };
        let raf = 0;
        let cachedRect = null;

        const paint = () => {
            card.style.setProperty('--ry', `${(cur.x * MAX_TILT).toFixed(2)}deg`);
            card.style.setProperty('--rx', `${(-cur.y * MAX_TILT).toFixed(2)}deg`);
            card.style.setProperty('--sc', (1 + cur.lift * 0.036).toFixed(4));
            card.style.setProperty('--px', (cur.px * 1.25).toFixed(3));
            card.style.setProperty('--py', (cur.py * 1.25).toFixed(3));
        };

        const tick = () => {
            let moving = false;
            for (const key of ['x', 'y', 'px', 'py', 'lift']) {
                const delta = tgt[key] - cur[key];
                if (Math.abs(delta) > 0.006) {
                    cur[key] += delta * 0.30;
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
            const rect = cachedRect || card.getBoundingClientRect();
            const w = rect.width;
            const h = rect.height;
            if (!w || !h) return;
            const cx = rect.left + w / 2;
            const cy = rect.top + h / 2;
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
            cachedRect = null;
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
            cachedRect = card.getBoundingClientRect();
            aim(event);
        });
        card.addEventListener('pointermove', (event) => {
            if (event.pointerType === 'touch' && !cachedRect) return;
            aim(event);
        }, { passive: true });
        card.addEventListener('pointerleave', rest);
        card.addEventListener('pointerdown', (event) => {
            cachedRect = card.getBoundingClientRect();
            card.classList.add('is-pressed');
            if (event.pointerType === 'touch') aim(event);
        }, { passive: true });
        card.addEventListener('pointerup', (event) => {
            card.classList.remove('is-pressed');
            if (event.pointerType === 'touch') rest();
        }, { passive: true });
        card.addEventListener('pointercancel', rest, { passive: true });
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

import { escapeHtml } from '../utils.js?v=0.0.52';
import { displayName, telegramUser } from './profile.js?v=1';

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

export function cardImageUrl(finish) {
    const safe = CARD_FINISHES.some((f) => f.id === finish) ? finish : DEFAULT_FINISH;
    return new URL(`../../v2/img/wallet-card/${safe}.webp`, import.meta.url).href;
}

// Facet edges are lifted off the flat art so the crystal lines parallax at
// different depths when the card tilts.
export function facetImageUrl(finish, tier) {
    const safe = CARD_FINISHES.some((f) => f.id === finish) ? finish : DEFAULT_FINISH;
    const name = tier === 'near' ? 'facets-near' : 'facets';
    return new URL(`../../v2/img/wallet-card/${safe}-${name}.webp`, import.meta.url).href;
}

export function walletCardHtml({ finish } = {}) {
    const active = CARD_FINISHES.some((f) => f.id === finish) ? finish : getCardFinish();
    const label = CARD_FINISHES.find((f) => f.id === active)?.label || 'یاقوت سرخ';
    const name = displayName();
    const id = String(telegramUser()?.id || '');
    const last4 = id.slice(-4).padStart(4, '0') || '0828';
    let balance = 0;
    try {
        const cached = JSON.parse(sessionStorage.getItem('faoxima_user_info') || 'null');
        if (cached && Number.isFinite(Number(cached.balance))) balance = Number(cached.balance);
    } catch (_) { }
    return `
        <div id="walletCard3D" class="wallet-card-3d relative w-full aspect-[458/291] rounded-xl select-none cursor-pointer" data-finish="${escapeHtml(active)}" data-balance="${balance}" style="--card-art:url('${cardImageUrl(active)}')">
            <div class="wallet-card-shell absolute inset-0 rounded-xl overflow-hidden border border-on-ruby-card/25">
                <img src="${cardImageUrl(active)}" alt="کارت کیف پول ${escapeHtml(label)}" class="wallet-card-art w-full h-full object-cover pointer-events-none" draggable="false">
                <img src="${cardImageUrl(active)}" alt="" aria-hidden="true" class="wallet-card-refract pointer-events-none" draggable="false">
                <div class="wallet-card-prism"></div>
                <div class="wallet-card-side-shade"></div>
                <div class="wallet-card-bottom-shade"></div>
            </div>
            <img data-card-facet="mid" src="${facetImageUrl(active, 'mid')}" alt="" aria-hidden="true" class="wallet-card-facet wallet-card-facet-mid pointer-events-none" draggable="false">
            <img data-card-facet="near" src="${facetImageUrl(active, 'near')}" alt="" aria-hidden="true" class="wallet-card-facet wallet-card-facet-near pointer-events-none" draggable="false">
            <div class="wallet-card-rim"></div>
            <div class="wallet-card-overlay">
                <div class="flex items-start justify-between gap-gutter-sm">
                    <span class="wallet-card-brand font-label" dir="ltr">Shadow <span>V2ray</span></span>
                    <div class="wallet-card-owner">
                        <span class="wallet-card-owner-label font-body text-body-sm">صاحب کارت</span>
                        <span class="wallet-card-name wallet-card-owner-name font-title text-title-sm">${escapeHtml(name)}</span>
                    </div>
                </div>
                <div class="wallet-card-meta">
                    <div class="flex flex-col" style="gap:2px">
                        <span dir="ltr" class="wallet-card-last4 wallet-card-code font-mono">•••• ${escapeHtml(last4)}</span>
                        <span class="wallet-card-brandline font-label">
                            <span class="material-symbols-outlined" style="font-variation-settings: 'FILL' 1;">diamond</span>
                            Crystalline
                        </span>
                    </div>
                    <div class="flex flex-col items-end" style="gap:2px">
                        <span class="wallet-card-balance-label font-body text-body-sm">موجودی کیف پول</span>
                        <span class="wallet-card-balance font-headline text-headline-md tabular-nums">${balance.toLocaleString('fa-IR')} تومان</span>
                    </div>
                </div>
            </div>
            <div id="walletGlare" class="wallet-card-glare pointer-events-none">
                <img data-card-glare-art src="${cardImageUrl(active)}" alt="" aria-hidden="true" class="wallet-card-glare-art" draggable="false">
            </div>
            <div class="wallet-card-touch pointer-events-none"></div>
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
            if (el) el.textContent = `•••• ${String(last4)}`;
        }
        if (balance != null && Number.isFinite(Number(balance))) {
            const value = Math.max(0, Math.round(Number(balance)));
            const el = card.querySelector('.wallet-card-balance');
            if (el) el.textContent = `${value.toLocaleString('fa-IR')} تومان`;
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
        const handleMove = (clientX, clientY) => {
            const rect = card.getBoundingClientRect();
            if (!rect.width || !rect.height) return;
            const x = (clientX - rect.left) / rect.width - 0.5;
            const y = (clientY - rect.top) / rect.height - 0.5;
            if (reduced) return;
            card.style.transform = `rotateY(${x * 36}deg) rotateX(${-y * 36}deg) scale(1.02)`;
            card.style.setProperty('--mx', `${((x + 0.5) * 100).toFixed(2)}%`);
            card.style.setProperty('--my', `${((y + 0.5) * 100).toFixed(2)}%`);
            card.classList.add('is-live');
        };
        const reset = () => {
            card.style.transform = 'rotateY(0deg) rotateX(0deg) scale(1)';
            card.style.setProperty('--mx', '50%');
            card.style.setProperty('--my', '50%');
            card.classList.remove('is-live');
        };
        card.addEventListener('pointermove', (event) => handleMove(event.clientX, event.clientY));
        card.addEventListener('pointerleave', reset);
        card.addEventListener('pointerup', reset);
        card.addEventListener('pointercancel', reset);
        card.addEventListener('pointerdown', (event) => {
            if (event.pointerType === 'touch') handleMove(event.clientX, event.clientY);
        });
    });
}

export function applyCardFinish(finish, scope) {
    const active = CARD_FINISHES.some((f) => f.id === finish) ? finish : getCardFinish();
    const label = CARD_FINISHES.find((f) => f.id === active)?.label || '';
    (scope || document).querySelectorAll('.wallet-card-3d').forEach((card) => {
        card.dataset.finish = active;
        card.style.setProperty('--card-art', `url('${cardImageUrl(active)}')`);
        card.querySelectorAll('.wallet-card-shell img').forEach((img) => {
            img.src = cardImageUrl(active);
        });
        card.querySelectorAll('[data-card-facet]').forEach((img) => {
            img.src = facetImageUrl(active, img.dataset.cardFacet);
        });
        const glare = card.querySelector('[data-card-glare-art]');
        if (glare) glare.src = cardImageUrl(active);
        const main = card.querySelector('.wallet-card-art');
        if (main) main.alt = `کارت کیف پول ${label}`;
    });
}

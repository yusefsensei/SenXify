// Inline SVG flags. Windows Chrome renders flag emoji as letter pairs, so the
// real cards use these shapes instead of the emoji that come from product names.
import { escapeHtml } from '../utils.js?v=0.0.52';

const FLAG_SHAPES = {
    TR: '<rect width="24" height="18" fill="#E30A17"/><circle cx="10.2" cy="9" r="4.2" fill="#FFF"/><circle cx="11.4" cy="9" r="3.4" fill="#E30A17"/><polygon points="15.2,9 13.7,9.5 14.3,8 13.3,6.8 14.8,6.9" fill="#FFF"/>',
    DE: '<rect width="24" height="6" y="0" fill="#111"/><rect width="24" height="6" y="6" fill="#DD0000"/><rect width="24" height="6" y="12" fill="#FFCE00"/>',
    FR: '<rect width="8" height="18" x="0" fill="#0055A4"/><rect width="8" height="18" x="8" fill="#FFF"/><rect width="8" height="18" x="16" fill="#EF4135"/>',
    PL: '<rect width="24" height="9" y="0" fill="#FFF"/><rect width="24" height="9" y="9" fill="#DC143C"/>',
    CZ: '<rect width="24" height="9" y="0" fill="#FFF"/><rect width="24" height="9" y="9" fill="#D7141A"/><polygon points="0,0 12,9 0,18" fill="#11457E"/>',
    JP: '<rect width="24" height="18" fill="#FFF"/><circle cx="12" cy="9" r="4.8" fill="#BC002D"/>',
    NL: '<rect width="24" height="6" y="0" fill="#AE1C28"/><rect width="24" height="6" y="6" fill="#FFF"/><rect width="24" height="6" y="12" fill="#21468B"/>',
    GB: '<rect width="24" height="18" fill="#012169"/><path d="M0 0 24 18M24 0 0 18" stroke="#FFF" stroke-width="4"/><path d="M0 0 24 18M24 0 0 18" stroke="#C8102E" stroke-width="2"/><path d="M12 0v18M0 9h24" stroke="#FFF" stroke-width="6"/><path d="M12 0v18M0 9h24" stroke="#C8102E" stroke-width="3"/>',
    US: '<rect width="24" height="18" fill="#FFF"/><g fill="#B22234"><rect width="24" height="2" y="0"/><rect width="24" height="2" y="4"/><rect width="24" height="2" y="8"/><rect width="24" height="2" y="12"/><rect width="24" height="2" y="16"/></g><rect width="10" height="10" fill="#3C3B6E"/>',
};

const EMOJI_CODES = {
    '🇹🇷': 'TR', '🇩🇪': 'DE', '🇫🇷': 'FR', '🇵🇱': 'PL',
    '🇨🇿': 'CZ', '🇯🇵': 'JP', '🇳🇱': 'NL', '🇬🇧': 'GB', '🇺🇸': 'US',
};

export const FLAG_NAMES = {
    TR: 'ترکیه', DE: 'آلمان', FR: 'فرانسه', PL: 'لهستان', CZ: 'چک',
    JP: 'ژاپن', NL: 'هلند', GB: 'انگلیس', US: 'آمریکا',
};

function emojiCodes(text) {
    return (String(text || '').match(/[\u{1F1E6}-\u{1F1FF}]{2}/gu) || [])
        .map((flag) => EMOJI_CODES[flag])
        .filter(Boolean);
}

// Country codes for a product title, from its emoji flags when present and
// from the product family otherwise.
export function flagCodes(name) {
    const codes = emojiCodes(name);
    if (codes.length) return [...new Set(codes)];
    const raw = String(name || '').toLowerCase();
    if (raw.includes('mtproto')) return ['FR'];
    if (/tunnel\s*7|tunnel7|tunnel pro/.test(raw)) return ['TR', 'DE', 'FR', 'PL', 'CZ', 'JP'];
    if (/tunnel\s*3|tunnel3|tunnel/.test(raw)) return ['TR', 'DE', 'FR'];
    return [];
}

export function flagRow(codes, cls = 'w-4 h-3') {
    const list = (codes || []).filter((code) => FLAG_SHAPES[code]);
    if (!list.length) return '';
    const label = list.map((code) => FLAG_NAMES[code] || code).join('، ');
    return `<span class="inline-flex items-center gap-1 flex-wrap" role="img" aria-label="${label}">${
        list.map((code) => `<svg class="${cls} rounded-sm shrink-0" viewBox="0 0 24 18" aria-hidden="true">${FLAG_SHAPES[code]}</svg>`).join('')
    }</span>`;
}

export function plainTitle(name) {
    return String(name || '')
        .replace(/[\u{1F1E6}-\u{1F1FF}]{2}/gu, '')
        .replace(/\s{2,}/g, ' ')
        .trim();
}

// Title plus its inline flags, for card headers. Falls back to plain text.
export function productTitleHtml(name, cls = 'w-4 h-3') {
    return `<span>${escapeHtml(plainTitle(name) || '—')}</span>${flagRow(flagCodes(name), cls)}`;
}

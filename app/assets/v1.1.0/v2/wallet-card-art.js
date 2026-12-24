// Hand-built crystal growth lattice for the wallet card. Coordinates share the
// card's 458x291 space. Each group carries its own pointer drift vector.

export const CRYSTAL_DEEP = `
    <svg class="wc-crystal wc-crystal-deep" viewBox="0 0 458 291" preserveAspectRatio="xMidYMid slice" aria-hidden="true" focusable="false">
        <g class="wc-drift" style="--dx:-2.4px;--dy:1.6px;--dr:.2deg">
            <g class="wc-glass-d">
                <path d="M312 -18L232 86L292 98Z M332 318L312 232L402 186Z M-30 24L38 -26L62 48Z M-24 80L-30 24L62 48Z"/>
            </g>
            <g class="wc-glass-a">
                <path d="M312 -18L292 98L398 72Z M262 196L238 310L280 310L282 204Z M148 62L86 116L62 48Z M312 232L350 132L422 70L402 186Z M438 318L332 318L402 186Z"/>
            </g>
            <g class="wc-glass-b">
                <path d="M232 86L262 196L282 204L292 98Z M-20 188L48 112L114 42L122 152Z M488 128L490 224L402 186Z M38 -26L112 -8L148 62L62 48Z"/>
            </g>
            <g class="wc-glass-e">
                <path d="M292 98L398 72L368 194L282 204Z M-20 188L122 152L86 310L-20 292Z M490 224L438 318L402 186Z M86 116L6 126L-24 80L62 48Z"/>
            </g>
            <path class="wc-s-faint" d="M238 310L262 196L232 86L312 -18L398 72L368 194L318 310Z M312 -18L292 98L282 204L280 310 M232 86L292 98L398 72 M262 196L282 204L368 194 M-20 188L48 112L114 42L176 86L210 160L164 250L86 310L-20 292Z M122 152L-20 188 M122 152L48 112 M122 152L114 42 M122 152L176 86 M122 152L210 160 M122 152L164 250 M122 152L86 310 M122 152L-20 292 M312 232L350 132L422 70L488 128L490 224L438 318L332 318Z M402 186L312 232 M402 186L350 132 M402 186L422 70 M402 186L488 128 M402 186L490 224 M402 186L438 318 M402 186L332 318 M-30 24L38 -26L112 -8L148 62L86 116L6 126L-24 80Z M62 48L-30 24 M62 48L38 -26 M62 48L112 -8 M62 48L148 62 M62 48L86 116 M62 48L6 126 M62 48L-24 80"/>
            <path class="wc-s-faint" d="M-20 136L122 152L292 98L402 186L490 224 M114 42L232 86L350 132L422 70 M86 310L280 310L332 318 M62 48L148 62L292 98"/>
        </g>
    </svg>`;

export const CRYSTAL_MID = `
    <svg class="wc-crystal wc-crystal-mid" viewBox="0 0 458 291" preserveAspectRatio="xMidYMid slice" aria-hidden="true" focusable="false">
        <g class="wc-drift" style="--dx:-4px;--dy:3px;--dr:-.45deg">
            <g class="wc-glass-a">
                <path d="M48 142L86 92L134 130Z M164 190L102 182L134 130Z M48 142L62 176L14 166Z M184 42L214 88L188 86Z M128 236L86 214L122 206Z M82 50L106 72L80 80Z M92 98L64 96L80 80Z M168 192L198 176L196 200Z M176 218L168 192L196 200Z"/>
            </g>
            <g class="wc-glass-d">
                <path d="M86 92L150 74L134 130Z M102 182L48 142L134 130Z M14 166L62 176L66 206Z M150 74L188 86L196 132Z M86 214L102 182L122 206Z M106 72L92 98L80 80Z M208 224L176 218L196 200Z"/>
            </g>
            <g class="wc-glass-b">
                <path d="M150 74L196 132L134 130Z M48 142L102 182L62 176Z M150 74L184 42L188 86Z M102 182L154 204L122 206Z M56 78L82 50L80 80Z M198 176L226 194L196 200Z"/>
            </g>
            <g class="wc-glass-e">
                <path d="M196 132L164 190L134 130Z M62 176L102 182L66 206Z M188 86L214 88L196 132Z M154 204L128 236L122 206Z M64 96L56 78L80 80Z M226 194L208 224L196 200Z"/>
            </g>
            <path class="wc-s-foil" d="M48 142L86 92L150 74L196 132L164 190L102 182Z"/>
            <path class="wc-s-ridge" d="M48 142L134 130L86 92 M134 130L150 74 M134 130L196 132 M134 130L164 190 M134 130L102 182"/>
            <path class="wc-s-hi" d="M48 142L14 166L66 206L102 182Z M150 74L184 42L214 88L196 132Z M102 182L154 204L128 236L86 214Z M168 192L198 176L226 194L208 224L176 218Z"/>
            <path class="wc-s-soft" d="M62 176L14 166 M62 176L66 206 M62 176L48 142 M62 176L102 182 M188 86L150 74 M188 86L184 42 M188 86L214 88 M188 86L196 132 M122 206L102 182 M122 206L154 204 M122 206L128 236 M122 206L86 214 M196 200L168 192 M196 200L198 176 M196 200L226 194 M196 200L208 224 M196 200L176 218"/>
            <path class="wc-s-soft" d="M56 78L82 50L106 72L92 98L64 96Z M80 80L56 78 M80 80L82 50 M80 80L106 72 M80 80L92 98 M80 80L64 96"/>
            <g class="wc-node">
                <circle cx="48" cy="142" r="1.5"/><circle cx="86" cy="92" r="1.3"/><circle cx="150" cy="74" r="1.5"/><circle cx="196" cy="132" r="1.7"/><circle cx="102" cy="182" r="1.3"/><circle cx="184" cy="42" r="1.4"/><circle cx="214" cy="88" r="1.3"/><circle cx="154" cy="204" r="1.2"/><circle cx="66" cy="206" r="1.2"/><circle cx="198" cy="176" r="1.2"/><circle cx="208" cy="224" r="1.2"/>
            </g>
        </g>
        <g class="wc-drift" style="--dx:5px;--dy:-3px;--dr:.5deg">
            <g class="wc-glass-b">
                <path d="M236 96L292 26L276 112Z M276 112L344 102L320 178L268 178Z M236 96L186 114L198 146Z M392 124L372 166L356 140Z M362 68L394 88L372 94Z"/>
            </g>
            <g class="wc-glass-a">
                <path d="M210 180L236 96L276 112L268 178Z M268 178L320 178L270 238Z M186 114L178 160L198 146Z M344 102L356 140L320 178Z M344 102L362 68L372 94Z M392 124L344 102L372 94Z"/>
            </g>
            <g class="wc-glass-d">
                <path d="M292 26L344 102L276 112Z M236 96L198 146L210 180Z M344 102L392 124L356 140Z M394 88L392 124L372 94Z"/>
            </g>
            <g class="wc-glass-e">
                <path d="M270 238L210 180L268 178Z M178 160L210 180L198 146Z M372 166L320 178L356 140Z"/>
            </g>
            <path class="wc-s-foil" d="M210 180L236 96L292 26L344 102L320 178L270 238Z"/>
            <path class="wc-s-ridge" d="M292 26L276 112L268 178L270 238 M236 96L276 112 M344 102L276 112 M210 180L268 178 M320 178L268 178"/>
            <path class="wc-s-hi" d="M236 96L186 114L178 160L210 180Z M344 102L392 124L372 166L320 178Z M344 102L362 68L394 88L392 124Z"/>
            <path class="wc-s-soft" d="M198 146L236 96 M198 146L186 114 M198 146L178 160 M198 146L210 180 M356 140L344 102 M356 140L392 124 M356 140L372 166 M356 140L320 178 M372 94L344 102 M372 94L362 68 M372 94L394 88 M372 94L392 124"/>
            <g class="wc-node">
                <circle cx="292" cy="26" r="1.8"/><circle cx="236" cy="96" r="1.4"/><circle cx="344" cy="102" r="1.7"/><circle cx="210" cy="180" r="1.3"/><circle cx="320" cy="178" r="1.5"/><circle cx="270" cy="238" r="1.5"/><circle cx="186" cy="114" r="1.2"/><circle cx="198" cy="146" r="1.1"/><circle cx="356" cy="140" r="1.2"/><circle cx="394" cy="88" r="1.3"/><circle cx="362" cy="68" r="1.1"/>
            </g>
        </g>
        <g class="wc-drift" style="--dx:-4px;--dy:-3px;--dr:.38deg">
            <g class="wc-glass-b">
                <path d="M392 136L440 176L398 182Z M354 188L324 206L362 216Z M424 112L456 130L428 150Z M440 176L472 152L448 204Z M470 232L430 250L448 204Z M442 236L452 262L424 252Z"/>
            </g>
            <g class="wc-glass-a">
                <path d="M408 226L354 188L398 182Z M324 206L338 236L362 216Z M408 226L354 188L362 216Z M456 130L440 176L428 150Z M472 152L494 186L448 204Z M408 226L440 176L448 204Z M408 226L442 236L424 252Z M402 252L408 226L424 252Z"/>
            </g>
            <g class="wc-glass-d">
                <path d="M354 188L392 136L398 182Z M382 234L408 226L362 216Z M392 136L424 112L428 150Z M430 250L408 226L448 204Z M426 280L402 252L424 252Z"/>
            </g>
            <g class="wc-glass-e">
                <path d="M440 176L408 226L398 182Z M338 236L382 234L362 216Z M440 176L392 136L428 150Z M494 186L470 232L448 204Z M452 262L426 280L424 252Z"/>
            </g>
            <path class="wc-s-foil" d="M392 136L440 176L408 226L354 188Z"/>
            <path class="wc-s-ridge" d="M392 136L398 182L408 226 M354 188L398 182L440 176"/>
            <path class="wc-s-hi" d="M354 188L324 206L338 236L382 234L408 226Z M392 136L424 112L456 130L440 176Z M440 176L472 152L494 186L470 232L430 250L408 226Z"/>
            <path class="wc-s-soft" d="M362 216L354 188 M362 216L324 206 M362 216L338 236 M362 216L382 234 M362 216L408 226 M428 150L392 136 M428 150L424 112 M428 150L456 130 M428 150L440 176 M448 204L440 176 M448 204L472 152 M448 204L494 186 M448 204L470 232 M448 204L430 250 M448 204L408 226 M408 226L442 236L452 262L426 280L402 252Z M424 252L408 226 M424 252L442 236 M424 252L452 262 M424 252L426 280 M424 252L402 252"/>
            <g class="wc-node">
                <circle cx="392" cy="136" r="1.6"/><circle cx="440" cy="176" r="1.4"/><circle cx="354" cy="188" r="1.5"/><circle cx="408" cy="226" r="1.4"/><circle cx="424" cy="112" r="1.2"/><circle cx="456" cy="130" r="1.3"/><circle cx="472" cy="152" r="1.1"/><circle cx="430" cy="250" r="1.2"/><circle cx="442" cy="236" r="1.1"/>
            </g>
        </g>
        <g class="wc-drift" style="--dx:3px;--dy:2px;--dr:-.3deg">
            <g class="wc-glass-b">
                <path d="M46 20L92 14L112 46L64 48Z M12 86L52 88L40 110Z M170 28L200 10L196 36Z M-16 104L12 86L2 120Z M-18 230L22 216L10 242Z"/>
            </g>
            <g class="wc-glass-d">
                <path d="M10 56L46 20L64 48Z M68 118L42 138L40 110Z M200 10L220 34L196 36Z M22 216L44 238L10 242Z"/>
            </g>
            <g class="wc-glass-a">
                <path d="M112 46L86 74L64 48Z M48 82L10 56L64 48Z M52 88L68 118L40 110Z M14 122L12 86L40 110Z M220 34L210 64L196 36Z M180 58L170 28L196 36Z M44 238L30 264L10 242Z"/>
            </g>
            <g class="wc-glass-e">
                <path d="M86 74L48 82L64 48Z M42 138L14 122L40 110Z M210 64L180 58L196 36Z M30 264L-8 272L10 242Z M-8 272L-18 230L10 242Z"/>
            </g>
            <path class="wc-s-soft" d="M10 56L46 20L92 14L112 46L86 74L48 82Z M64 48L10 56 M64 48L46 20 M64 48L92 14 M64 48L112 46 M64 48L86 74 M64 48L48 82 M12 86L52 88L68 118L42 138L14 122Z M40 110L12 86 M40 110L52 88 M40 110L68 118 M40 110L42 138 M40 110L14 122 M-16 104L12 86L18 122L4 154L-16 146Z M2 120L12 86 M2 120L18 122 M2 120L4 154 M2 120L-16 104"/>
            <path class="wc-s-hi" d="M170 28L200 10L220 34L210 64L180 58Z"/>
            <path class="wc-s-soft" d="M196 36L170 28 M196 36L200 10 M196 36L220 34 M196 36L210 64 M196 36L180 58 M-18 230L22 216L44 238L30 264L-8 272Z M10 242L-18 230 M10 242L22 216 M10 242L44 238 M10 242L30 264 M10 242L-8 272"/>
            <g class="wc-node">
                <circle cx="112" cy="46" r="1.2"/><circle cx="86" cy="74" r="1.1"/><circle cx="200" cy="10" r="1.2"/><circle cx="220" cy="34" r="1.3"/><circle cx="40" cy="110" r="1.2"/><circle cx="10" cy="242" r="1.1"/>
            </g>
        </g>
        <g class="wc-drift" style="--dx:-3px;--dy:4px;--dr:.32deg">
            <g class="wc-glass-a">
                <path d="M270 238L306 258L264 262Z M224 252L270 238L264 262Z M196 242L180 262L210 262Z"/>
            </g>
            <g class="wc-glass-e">
                <path d="M306 258L294 286L264 262Z M180 262L204 280L210 262Z"/>
            </g>
            <g class="wc-glass-b">
                <path d="M294 286L246 280L264 262Z M224 252L196 242L210 262Z M246 280L224 252L210 262Z"/>
            </g>
            <g class="wc-glass-d">
                <path d="M246 280L224 252L264 262Z M204 280L246 280L210 262Z"/>
            </g>
            <path class="wc-s-hi" d="M270 238L306 258L294 286L246 280L224 252Z M224 252L196 242L180 262L204 280L246 280Z"/>
            <path class="wc-s-soft" d="M264 262L270 238 M264 262L306 258 M264 262L294 286 M264 262L246 280 M264 262L224 252 M210 262L224 252 M210 262L196 242 M210 262L180 262 M210 262L204 280 M210 262L246 280"/>
            <g class="wc-node">
                <circle cx="306" cy="258" r="1.4"/><circle cx="294" cy="286" r="1.2"/><circle cx="246" cy="280" r="1.2"/><circle cx="224" cy="252" r="1.5"/><circle cx="196" cy="242" r="1.2"/><circle cx="180" cy="262" r="1.2"/><circle cx="204" cy="280" r="1.1"/>
            </g>
        </g>
        <g class="wc-drift" style="--dx:4px;--dy:2px;--dr:.25deg">
            <path class="wc-s-faint" d="M200 10L236 -10 M220 34L292 26 M112 46L150 74 M86 92L64 60 M10 56L-20 40 M4 154L48 142 M456 130L486 108 M424 112L438 70"/>
            <path class="wc-s-soft" d="M196 132L276 112 M226 194L268 178 M176 218L196 242 M320 178L372 166 M372 166L354 188 M394 88L424 112 M306 258L338 236"/>
        </g>
    </svg>`;

export const CRYSTAL_NEAR = `
    <svg class="wc-crystal wc-crystal-near" viewBox="0 0 458 291" preserveAspectRatio="xMidYMid slice" aria-hidden="true" focusable="false">
        <g class="wc-drift" style="--dx:-7px;--dy:4px;--dr:.9deg">
            <g class="wc-glass-b"><path d="M88 60L108 46L104 64Z"/></g>
            <g class="wc-glass-d"><path d="M108 46L122 64L104 64Z"/></g>
            <g class="wc-glass-a"><path d="M122 64L102 82L104 64Z"/></g>
            <g class="wc-glass-e"><path d="M102 82L88 60L104 64Z"/></g>
            <path class="wc-s-hi" d="M88 60L108 46L122 64L102 82Z"/>
            <path class="wc-s-soft" d="M104 64L88 60 M104 64L108 46 M104 64L122 64 M104 64L102 82 M122 64L150 74"/>
            <g class="wc-node"><circle cx="108" cy="46" r="1.3"/><circle cx="122" cy="64" r="1.1"/><circle cx="102" cy="82" r="1.2"/></g>
        </g>
        <g class="wc-drift" style="--dx:9px;--dy:-5px;--dr:-.8deg">
            <g class="wc-glass-a"><path d="M404 82L430 70L422 90Z M402 102L404 82L422 90Z"/></g>
            <g class="wc-glass-b"><path d="M430 70L442 92L422 90Z"/></g>
            <g class="wc-glass-e"><path d="M442 92L424 110L422 90Z"/></g>
            <g class="wc-glass-d"><path d="M424 110L402 102L422 90Z"/></g>
            <path class="wc-s-hi" d="M404 82L430 70L442 92L424 110L402 102Z"/>
            <path class="wc-s-soft" d="M422 90L404 82 M422 90L430 70 M422 90L442 92 M422 90L424 110 M422 90L402 102 M402 102L394 88"/>
            <g class="wc-node"><circle cx="430" cy="70" r="1.3"/><circle cx="442" cy="92" r="1.2"/><circle cx="424" cy="110" r="1.2"/></g>
        </g>
        <g class="wc-drift" style="--dx:-8px;--dy:-4px;--dr:.7deg">
            <g class="wc-glass-b"><path d="M340 196L360 186L356 204Z"/></g>
            <g class="wc-glass-d"><path d="M360 186L374 202L356 204Z"/></g>
            <g class="wc-glass-a"><path d="M374 202L360 220L356 204Z M342 216L340 196L356 204Z"/></g>
            <g class="wc-glass-e"><path d="M360 220L342 216L356 204Z"/></g>
            <path class="wc-s-hi" d="M340 196L360 186L374 202L360 220L342 216Z"/>
            <path class="wc-s-soft" d="M356 204L340 196 M356 204L360 186 M356 204L374 202 M356 204L360 220 M356 204L342 216 M342 196L354 188"/>
            <g class="wc-node"><circle cx="360" cy="186" r="1.2"/><circle cx="374" cy="202" r="1.2"/><circle cx="342" cy="216" r="1.1"/></g>
        </g>
        <g class="wc-drift" style="--dx:6px;--dy:5px;--dr:-.6deg">
            <g class="wc-glass-a"><path d="M18 196L36 188L32 203Z M16 212L18 196L32 203Z"/></g>
            <g class="wc-glass-b"><path d="M36 188L46 204L32 203Z"/></g>
            <g class="wc-glass-e"><path d="M46 204L32 218L32 203Z"/></g>
            <g class="wc-glass-d"><path d="M32 218L16 212L32 203Z"/></g>
            <path class="wc-s-hi" d="M18 196L36 188L46 204L32 218L16 212Z"/>
            <path class="wc-s-soft" d="M32 203L18 196 M32 203L36 188 M32 203L46 204 M32 203L32 218 M32 203L16 212 M18 196L14 166"/>
            <g class="wc-node"><circle cx="36" cy="188" r="1.1"/><circle cx="46" cy="204" r="1.1"/><circle cx="32" cy="218" r="1.1"/></g>
        </g>
        <g class="wc-drift" style="--dx:8px;--dy:3px;--dr:.6deg">
            <g class="wc-glass-b"><path d="M420 250L446 244L438 260Z"/></g>
            <g class="wc-glass-d"><path d="M446 244L456 262L438 260Z"/></g>
            <g class="wc-glass-a"><path d="M456 262L438 278L438 260Z M418 266L420 250L438 260Z"/></g>
            <g class="wc-glass-e"><path d="M438 278L418 266L438 260Z"/></g>
            <path class="wc-s-hi" d="M420 250L446 244L456 262L438 278L418 266Z"/>
            <path class="wc-s-soft" d="M438 260L420 250 M438 260L446 244 M438 260L456 262 M438 260L438 278 M438 260L418 266 M418 266L408 226"/>
            <g class="wc-node"><circle cx="446" cy="244" r="1.2"/><circle cx="456" cy="262" r="1.1"/><circle cx="418" cy="266" r="1.1"/></g>
        </g>
        <g class="wc-drift wc-stars" style="--dx:11px;--dy:-6px;--dr:.5deg">
            <path d="M292 17 l1.7 6.3 6.3 1.7 -6.3 1.7 -1.7 6.3 -1.7 -6.3 -6.3 -1.7 6.3 -1.7 z"/>
            <path d="M134 122 l1.4 6.6 6.6 1.4 -6.6 1.4 -1.4 6.6 -1.4 -6.6 -6.6 -1.4 6.6 -1.4 z"/>
            <path d="M392 130.5 l1 4.5 4.5 1 -4.5 1 -1 4.5 -1 -4.5 -4.5 -1 4.5 -1 z"/>
            <path d="M224 246 l1.1 4.9 4.9 1.1 -4.9 1.1 -1.1 4.9 -1.1 -4.9 -4.9 -1.1 4.9 -1.1 z"/>
            <path d="M456 125 l1 4 4 1 -4 1 -1 4 -1 -4 -4 -1 4 -1 z"/>
        </g>
        <g class="wc-drift wc-node-soft" style="--dx:6px;--dy:3px;--dr:.2deg">
            <circle cx="276" cy="112" r="1.1"/><circle cx="268" cy="178" r="1.1"/><circle cx="398" cy="182" r="1.2"/><circle cx="188" cy="86" r="1.1"/><circle cx="198" cy="146" r="1"/><circle cx="356" cy="140" r="1.1"/><circle cx="372" cy="94" r="1.1"/><circle cx="362" cy="216" r="1.1"/><circle cx="428" cy="150" r="1.1"/><circle cx="448" cy="204" r="1.1"/><circle cx="424" cy="252" r="1"/><circle cx="196" cy="36" r="1"/><circle cx="80" cy="80" r="1"/><circle cx="64" cy="48" r="1.1"/><circle cx="122" cy="152" r="1.1"/><circle cx="402" cy="186" r="1.2"/><circle cx="62" cy="48" r="1.1"/><circle cx="104" cy="64" r="1"/><circle cx="422" cy="90" r="1"/><circle cx="356" cy="204" r="1"/><circle cx="32" cy="203" r="1"/><circle cx="438" cy="260" r="1"/>
        </g>
    </svg>`;

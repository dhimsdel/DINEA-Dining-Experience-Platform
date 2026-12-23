<?php $__env->startSection('content'); ?>
    <?php
        // Daftar media slider hero (foto / video) & konfigurasi teks dinamis (bisa diubah Admin/Manager)
        $heroSlideItems = collect($heroSlides ?? [])
            ->map(function ($slide): array {
                if (is_array($slide)) {
                    return [
                        'url' => (string) ($slide['url'] ?? ''),
                        'media_type' => ($slide['media_type'] ?? 'image') === 'video' ? 'video' : 'image',
                    ];
                }

                return ['url' => '', 'media_type' => 'image'];
            })
            ->filter(fn (array $item): bool => $item['url'] !== '')
            ->values()
            ->all();

        $heroLocale = app()->getLocale();
        $heroTitleLine1 = trim((string) ($heroConfig['title_line_1'] ?? ''));
        $heroTitleLine2 = trim((string) ($heroConfig['title_line_2'] ?? ''));
        $heroSubtitleRaw = $heroLocale === 'en'
            ? (string) ($heroConfig['subtitle_en'] ?? '')
            : (string) ($heroConfig['subtitle_id'] ?? '');
        $heroSubtitleLines = trim($heroSubtitleRaw) !== ''
            ? array_values(array_filter(preg_split('/\r\n|\r|\n/', $heroSubtitleRaw) ?: [], fn ($line) => trim($line) !== ''))
            : [];
        $heroHasText = $heroTitleLine1 !== '' || $heroTitleLine2 !== '' || count($heroSubtitleLines) > 0;
        $heroIntervalMs = max(2, min(30, (int) ($heroConfig['interval_seconds'] ?? 5))) * 1000;

        $outletCards = $outlets->map(function ($outlet): array {
            $code = strtolower((string) $outlet->code);
            $isNovotel = $code === 'novotel';
            $isIbis = $code === 'ibis';
            return [
                'slug' => $outlet->code,
                'name' => $isNovotel ? 'NOVOTEL' : ($isIbis ? 'Ibis' : $outlet->name),
                'sub' => $isNovotel ? 'Food Exchange' : ($isIbis ? 'Ibis Kitchen' : (app()->getLocale() === 'en' ? 'Restaurant' : 'Restoran')),
                'desc' => $isNovotel ? __('ui.novotel_desc') : ($isIbis ? __('ui.ibis_desc') : ($outlet->address ?: __('ui.outlets_sub'))),
                'btn' => $isNovotel ? __('ui.novotel_btn') : ($isIbis ? __('ui.ibis_btn') : __('ui.reserve_now')),
                'img' => $outlet->image_url,
                'open' => (bool) $outlet->is_active,
                'card' => $isIbis
                    ? 'before:bg-[linear-gradient(180deg,rgba(255,120,130,.45),rgba(210,30,45,.85))] hover:shadow-[0_18px_36px_rgba(210,30,45,.4)] focus-visible:shadow-[0_18px_36px_rgba(210,30,45,.4)]'
                    : 'before:bg-[linear-gradient(180deg,rgba(120,110,200,.55),rgba(60,40,130,.85))] hover:shadow-[0_18px_36px_rgba(60,40,130,.4)] focus-visible:shadow-[0_18px_36px_rgba(60,40,130,.4)]',
                'btnc' => $isIbis
                    ? 'text-ibis group-hover:bg-ibis-dark group-hover:text-white group-focus-visible:bg-ibis-dark group-focus-visible:text-white'
                    : 'text-novotel-dark group-hover:bg-novotel-dark group-hover:text-white group-focus-visible:bg-novotel-dark group-focus-visible:text-white',
            ];
        });
    ?>

    <?php $__env->startPush('styles'); ?>
        <?php $__currentLoopData = $heroSlideItems; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $preloadSlide): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
            <?php if(($preloadSlide['media_type'] ?? 'image') === 'image'): ?>
                <link rel="preload" as="image" href="<?php echo e($preloadSlide['url']); ?>" <?php if($loop->first): ?> fetchpriority="high" <?php endif; ?>>
            <?php endif; ?>
        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
        <style>
            /* Desain asli Hero: tidak tertarik di desktop & proporsional di semua ukuran device */
            #hero {
                width: 100%;
                aspect-ratio: 4 / 3;
                min-height: 240px !important;
                max-height: 520px;
                padding: clamp(20px, 5vw, 48px) clamp(16px, 4vw, 32px) clamp(34px, 6vw, 48px);
            }
            @media (min-width: 1024px) {
                #hero {
                    aspect-ratio: auto;
                    min-height: clamp(460px, 65vh, 660px) !important;
                    max-height: 680px;
                }
            }
            #hero .hero-track > div {
                background-size: cover !important;
                background-position: center center !important;
                background-repeat: no-repeat !important;
            }
            #hero h1 {
                font-size: clamp(1.55rem, 5.2vw, 4.9rem);
                line-height: 1.08;
                margin-bottom: clamp(8px, 1.5vw, 16px);
            }
            #hero p {
                font-size: clamp(0.8125rem, 1.65vw, 1.35rem);
                line-height: 1.42;
                margin-bottom: clamp(14px, 2.5vw, 32px);
            }
            #hero #btn-reservasi {
                padding: clamp(9px, 1.4vw, 15px) clamp(18px, 2.8vw, 36px);
                font-size: clamp(0.875rem, 1.35vw, 1.125rem);
            }

            /* Desain asli Card Outlet: selalu kiri-kanan proporsional di semua device & gambar tidak tertarik */
            .outlet-row {
                display: grid;
                grid-template-columns: minmax(0, 1fr) minmax(0, 1fr);
                gap: clamp(10px, 2.8vw, 24px);
                align-items: stretch;
            }
            @media (min-width: 768px) {
                .outlet-row {
                    grid-template-columns: minmax(0, 1fr) 1px minmax(0, 1fr);
                    gap: clamp(20px, 4vw, 64px);
                }
            }
            #pilih-restoran .outlet-card {
                min-height: clamp(210px, 34vw, 360px);
                border-radius: clamp(14px, 1.8vw, 22px);
            }
            #pilih-restoran .outlet-card::after {
                background-size: cover !important;
                background-position: center !important;
                background-repeat: no-repeat !important;
            }
            #pilih-restoran .outlet-card > div {
                padding: clamp(12px, 2.8vw, 36px);
            }
            #pilih-restoran .outlet-card h3 {
                font-size: clamp(1.2rem, 3.6vw, 3rem);
                line-height: 1.1;
            }
            #pilih-restoran .outlet-card > div > span:first-of-type {
                font-size: clamp(0.85rem, 1.9vw, 1.5rem);
                margin-bottom: clamp(6px, 1.5vw, 20px);
            }
            #pilih-restoran .outlet-card p {
                font-size: clamp(0.72rem, 1.45vw, 1rem);
                line-height: 1.45;
                max-width: 100%;
                margin-bottom: clamp(10px, 2vw, 24px);
            }
            #pilih-restoran .outlet-card > div > span:last-of-type {
                font-size: clamp(0.75rem, 1.5vw, 1.25rem);
                padding: clamp(6px, 1vw, 10px) clamp(10px, 1.8vw, 20px);
                gap: clamp(6px, 1.2vw, 12px);
            }
            .ev-section {
                background: #ffffff;
                padding: 48px 0 52px;
            }
            @media (min-width: 768px) {
                .ev-section { padding: 64px 0 72px; }
            }
            .ev-wrap {
                max-width: 80rem;
                margin: 0 auto;
                padding: 0 16px;
            }
            .ev-carousel {
                position: relative;
                width: 100%;
            }
            .ev-track {
                display: flex;
                flex-direction: row;
                flex-wrap: nowrap;
                align-items: stretch;
                gap: 20px;
                overflow-x: auto;
                scroll-snap-type: x mandatory;
                scroll-behavior: smooth;
                -webkit-overflow-scrolling: touch;
                scrollbar-width: none;
                padding: 6px 2px 14px;
                cursor: grab;
            }
            .ev-track.ev-dragging {
                cursor: grabbing;
                scroll-behavior: auto;
                scroll-snap-type: none;
            }
            .ev-track::-webkit-scrollbar { display: none; }
            .ev-track.ev-centered { justify-content: center; }

            .ev-card {
                box-sizing: border-box;
                flex: 0 0 86%;
                max-width: 360px;
                min-width: 0;
                scroll-snap-align: start;
                display: flex;
                flex-direction: column;
                overflow: hidden;
                border-radius: 16px;
                border: 1px solid #e2e8f0;
                background: #ffffff;
                box-shadow: 0 4px 16px rgba(15, 23, 42, 0.05);
                transition: transform 0.25s ease, box-shadow 0.25s ease;
            }
            .ev-track.ev-single .ev-card {
                flex: 0 0 100%;
                max-width: 440px;
            }
            @media (min-width: 640px) {
                .ev-card {
                    flex: 0 0 calc((100% - 20px) / 2);
                    max-width: calc((100% - 20px) / 2);
                }
                .ev-track.ev-single .ev-card {
                    flex: 0 0 440px;
                    max-width: 440px;
                }
            }
            @media (min-width: 1024px) {
                .ev-card {
                    flex: 0 0 calc((100% - 40px) / 3);
                    max-width: calc((100% - 40px) / 3);
                }
                .ev-track.ev-single .ev-card {
                    flex: 0 0 440px;
                    max-width: 440px;
                }
            }
            .ev-card:hover {
                transform: translateY(-3px);
                box-shadow: 0 12px 26px rgba(36, 33, 95, 0.1);
            }

            .ev-media {
                position: relative;
                width: 100%;
                height: 220px;
                background: linear-gradient(180deg, #f4f6fb 0%, #eaedf7 100%);
                border-bottom: 1px solid #e2e8f0;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 10px;
                overflow: hidden;
                flex-shrink: 0;
            }
            @media (min-width: 640px) {
                .ev-media { height: 240px; }
            }
            .ev-media img {
                display: block;
                max-width: 100%;
                max-height: 100%;
                width: auto;
                height: auto;
                object-fit: contain;
                object-position: center;
                user-select: none;
                -webkit-user-drag: none;
            }
            .ev-media-empty {
                width: 100%;
                height: 100%;
                display: grid;
                place-items: center;
                border-radius: 10px;
                background: #eef2ff;
                color: #312e81;
                font-size: 0.75rem;
                font-weight: 600;
                letter-spacing: 0.05em;
            }

            .ev-body {
                display: flex;
                flex: 1 1 auto;
                flex-direction: column;
                padding: 18px 20px 20px;
            }
            .ev-meta {
                display: flex;
                flex-wrap: wrap;
                align-items: center;
                justify-content: space-between;
                gap: 6px;
            }
            .ev-tag {
                font-size: 0.75rem;
                font-weight: 600;
                color: #3730a3;
            }
            .ev-price {
                display: inline-flex;
                align-items: center;
                border-radius: 9999px;
                background: #eef2ff;
                padding: 2px 10px;
                font-size: 0.7rem;
                font-weight: 600;
                color: #24215f;
            }
            .ev-title {
                margin-top: 8px;
                font-size: 1.0625rem;
                font-weight: 600;
                line-height: 1.35;
                color: #0f172a;
            }
            .ev-desc {
                margin-top: 8px;
                font-size: 0.875rem;
                line-height: 1.55;
                color: #475569;
                display: -webkit-box;
                -webkit-line-clamp: 3;
                -webkit-box-orient: vertical;
                overflow: hidden;
            }
            .ev-footer {
                margin-top: auto;
                padding-top: 14px;
                display: flex;
                flex-wrap: wrap;
                align-items: center;
                justify-content: space-between;
                gap: 10px;
                border-top: 1px solid #f1f5f9;
            }
            .ev-dates {
                font-size: 0.75rem;
                color: #64748b;
            }
            .ev-cta {
                display: inline-flex;
                align-items: center;
                gap: 6px;
                border-radius: 8px;
                background: #24215f;
                padding: 8px 14px;
                font-size: 0.75rem;
                font-weight: 600;
                color: #ffffff;
                text-decoration: none;
                transition: background-color 0.2s ease, transform 0.2s ease;
                margin-left: auto;
            }
            .ev-cta:hover {
                background: #181644;
                transform: translateY(-1px);
            }

            .ev-nav-btn {
                position: absolute;
                top: 50%;
                transform: translateY(-50%);
                z-index: 10;
                width: 40px;
                height: 40px;
                border-radius: 9999px;
                border: 1px solid #d5dce8;
                background: rgba(255, 255, 255, 0.96);
                color: #24215f;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                box-shadow: 0 8px 20px rgba(15, 23, 42, 0.14);
                transition: background-color 0.2s ease, color 0.2s ease, opacity 0.2s ease, transform 0.2s ease;
            }
            .ev-nav-btn:hover:not(:disabled) {
                background: #24215f;
                color: #ffffff;
                border-color: #24215f;
            }
            .ev-nav-btn:disabled {
                opacity: 0.35;
                cursor: not-allowed;
            }
            .ev-nav-prev { left: 6px; }
            .ev-nav-next { right: 6px; }
            @media (min-width: 1280px) {
                .ev-nav-prev { left: -10px; }
                .ev-nav-next { right: -10px; }
            }
            .ev-nav-btn[hidden], .ev-dots[hidden] { display: none !important; }

            .ev-dots {
                margin-top: 14px;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 8px;
            }
            .ev-dots button {
                width: 9px;
                height: 9px;
                padding: 0;
                border: 0;
                border-radius: 9999px;
                background: #cbd5e1;
                cursor: pointer;
                transition: width 0.25s ease, background-color 0.25s ease;
            }
            .ev-dots button:hover { background: #94a3b8; }
            .ev-dots button.active {
                width: 26px;
                background: #24215f;
            }
        </style>
    <?php $__env->stopPush(); ?>

    
    <section id="hero" data-interval="<?php echo e($heroIntervalMs); ?>"
             class="relative grid min-h-[380px] place-items-center overflow-hidden bg-[#22215d] px-5 py-12 text-center text-white sm:min-h-[460px] md:min-h-[clamp(480px,70vh,680px)] md:py-14"
             style="background-image:linear-gradient(135deg,#21205c 0%,#49477f 52%,#8b7890 100%)">

        <div class="hero-track absolute inset-0 flex will-change-transform">
            <?php $__currentLoopData = $heroSlideItems; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $slideItem): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                <?php if($slideItem['media_type'] === 'video'): ?>
                    <div class="relative h-full flex-none basis-full overflow-hidden bg-neutral-900" data-slide-video>
                        <video src="<?php echo e($slideItem['url']); ?>"
                               class="h-full w-full object-cover"
                               autoplay muted loop playsinline preload="<?php echo e($loop->first ? 'auto' : 'metadata'); ?>"></video>
                    </div>
                <?php else: ?>
                    <div class="relative h-full flex-none basis-full overflow-hidden">
                        <img src="<?php echo e($slideItem['url']); ?>"
                             alt=""
                             aria-hidden="true"
                             loading="eager"
                             decoding="async"
                             <?php if($loop->first): ?> fetchpriority="high" <?php endif; ?>
                             class="block h-full w-full object-cover object-center select-none">
                    </div>
                <?php endif; ?>
            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
        </div>

        <?php if($heroHasText): ?>
            <div class="absolute inset-0 z-[1] bg-black/30"></div>

            <div class="relative z-[2] max-w-[900px] [text-shadow:0_2px_12px_rgba(0,0,0,.3)]">
                <?php if($heroTitleLine1 !== '' || $heroTitleLine2 !== ''): ?>
                    <h1 class="mb-3 text-[2.4rem] leading-[1.1] font-bold sm:text-5xl md:mb-4 md:text-6xl lg:text-[5.2rem]">
                        <?php echo e($heroTitleLine1); ?><?php if($heroTitleLine1 !== '' && $heroTitleLine2 !== ''): ?><br><?php endif; ?><?php echo e($heroTitleLine2); ?>

                    </h1>
                <?php endif; ?>
                <?php if(count($heroSubtitleLines) > 0): ?>
                    <p class="text-sm leading-snug sm:text-base md:text-xl lg:text-[1.4rem]">
                        <?php $__currentLoopData = $heroSubtitleLines; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $sLine): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><?php echo e($sLine); ?><?php if(! $loop->last): ?><br class="max-md:hidden"> <?php endif; ?> <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                    </p>
                <?php endif; ?>
            </div>
        <?php endif; ?>

        <?php if(count($heroSlideItems) > 1): ?>
            <div class="hero-dots absolute inset-x-0 bottom-4 z-[3] flex justify-center gap-2.5 md:bottom-5" aria-label="<?php echo e(__('ui.choose_image')); ?>"></div>
        <?php endif; ?>
    </section>

    
    <?php if(($activeContents ?? collect())->isNotEmpty()): ?>
        <section id="event-dan-promosi" class="ev-section">
            <div class="ev-wrap">
                <div class="mb-8 text-center md:mb-10">
                    <h2 class="text-2xl font-semibold text-slate-900 md:text-4xl"><?php echo e(__('ui.public_events_title')); ?></h2>
                    <p class="mx-auto mt-2 max-w-2xl text-sm text-slate-500 md:text-base"><?php echo e(__('ui.public_events_sub')); ?></p>
                </div>

                <div id="event-carousel" class="ev-carousel">
                    <button type="button" data-ev-prev hidden aria-label="Event sebelumnya" class="ev-nav-btn ev-nav-prev">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m15 18-6-6 6-6"/></svg>
                    </button>

                    <div class="ev-track <?php echo e($activeContents->count() === 1 ? 'ev-single' : ''); ?>" role="region" aria-label="<?php echo e(__('ui.public_events_title')); ?>">
                        <?php $__currentLoopData = $activeContents; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $content): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                            <article class="ev-card">
                                <div class="ev-media">
                                    <?php if($content->image_url): ?>
                                        <img src="<?php echo e($content->image_url); ?>" alt="<?php echo e($content->title); ?>" loading="lazy">
                                    <?php else: ?>
                                        <div class="ev-media-empty"><?php echo e(__('ui.public_events_image')); ?></div>
                                    <?php endif; ?>
                                </div>
                                <div class="ev-body">
                                    <div class="ev-meta">
                                        <p class="ev-tag"><?php echo e(__('ui.public_content_' . $content->content_type)); ?> · <?php echo e($content->outlet?->name); ?></p>
                                        <?php if((float) $content->price_per_pax > 0): ?>
                                            <span class="ev-price">Rp<?php echo e(number_format((float) $content->price_per_pax, 0, ',', '.')); ?><?php echo e($content->content_type === 'event' ? '/pax' : ''); ?></span>
                                        <?php endif; ?>
                                    </div>
                                    <h3 class="ev-title"><?php echo e($content->title); ?></h3>
                                    <p class="ev-desc"><?php echo e($content->description); ?></p>

                                    <div class="ev-footer">
                                        <?php if($content->starts_on || $content->ends_on): ?>
                                            <p class="ev-dates">
                                                <?php echo e($content->starts_on?->locale(app()->getLocale())->translatedFormat('d M Y') ?? ''); ?>

                                                <?php if($content->ends_on): ?>– <?php echo e($content->ends_on->locale(app()->getLocale())->translatedFormat('d M Y')); ?><?php endif; ?>
                                            </p>
                                        <?php endif; ?>

                                        <?php if($content->outlet): ?>
                                            <a href="<?php echo e($content->content_type === 'event'
                                                ? route('reservasi.outlet', ['outlet' => $content->outlet->code, 'event_id' => $content->outlet_contents_id])
                                                : route('reservasi.outlet', ['outlet' => $content->outlet->code, 'promo_id' => $content->outlet_contents_id])); ?>"
                                               class="ev-cta">
                                                <?php echo e($content->content_type === 'event' ? (app()->getLocale() === 'en' ? 'Reserve Event' : 'Reservasi Event') : __('ui.reserve_now')); ?>

                                                <span aria-hidden="true">→</span>
                                            </a>
                                        <?php endif; ?>
                                    </div>
                                </div>
                            </article>
                        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                    </div>

                    <button type="button" data-ev-next hidden aria-label="Event berikutnya" class="ev-nav-btn ev-nav-next">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m9 18 6-6-6-6"/></svg>
                    </button>

                    <div class="ev-dots" hidden aria-label="Navigasi carousel event"></div>
                </div>
            </div>
        </section>
    <?php endif; ?>

    
    <section id="pilih-restoran" class="outlets bg-white pt-14 pb-16 text-center md:min-h-[calc(100vh-5rem)] md:pt-[5.5rem] md:pb-28" style="background:#ffffff;">
        <div class="mx-auto w-full max-w-7xl px-4">
            <h2 class="mb-3 text-[1.75rem] font-semibold sm:text-3xl md:mb-5 md:text-5xl"><?php echo e(__('ui.outlets_title')); ?></h2>
            <p class="mx-auto mb-8 max-w-md text-sm sm:text-base md:mb-[4.5rem] md:max-w-none md:text-xl">
                <?php echo e(__('ui.outlets_sub')); ?>

            </p>

            <div class="outlet-row mx-auto w-full max-w-[1200px]">
                <?php $__currentLoopData = $outletCards; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $o): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                    <?php
                        $open = $o['open'];
                        $tag  = $open ? 'a' : 'div';
                    ?>

                    <<?php echo e($tag); ?>

                        <?php if($open): ?> href="<?php echo e(route('reservasi.outlet', $o['slug'])); ?>" <?php else: ?> aria-disabled="true" <?php endif; ?>
                        style="--card-img: <?php echo e($o['img'] ? 'url(' . $o['img'] . ')' : 'none'); ?>"
                        class="outlet-card group relative isolate block min-h-[230px] overflow-hidden rounded-2xl bg-neutral-700 text-left text-white transition duration-300 hover:-translate-y-2 focus-visible:-translate-y-2 focus-visible:outline-none sm:min-h-[280px] md:min-h-[360px] md:rounded-[22px]
                               before:absolute before:inset-0 before:-z-10 before:transition-opacity before:duration-300 hover:before:opacity-90 focus-visible:before:opacity-90
                               after:absolute after:inset-0 after:-z-20 after:bg-[image:var(--card-img)] after:bg-cover after:bg-center after:transition-transform after:duration-700 hover:after:scale-110 focus-visible:after:scale-110
                               <?php echo e($o['card']); ?> <?php echo e($open ? '' : 'pointer-events-none grayscale opacity-70'); ?>">
                        <div class="flex h-full flex-col p-5 sm:p-7 md:p-9">
                            <h3 class="text-3xl leading-[1.1] font-medium tracking-[.06em] sm:text-4xl md:text-5xl"><?php echo e($o['name']); ?></h3>
                            <span class="mb-3 block text-lg font-light md:mb-5 md:text-2xl"><?php echo e($o['sub']); ?></span>
                            <p class="mb-5 max-w-[92%] text-sm leading-relaxed md:mb-6 md:text-base"><?php echo e($o['desc']); ?></p>
                            <span class="mt-auto inline-flex gap-3 self-start rounded-md bg-white px-4 py-2 text-base transition-all duration-200 group-hover:gap-5 group-focus-visible:gap-5 md:px-5 md:py-2.5 md:text-xl <?php echo e($o['btnc']); ?>">
                                <?php echo e($open ? $o['btn'] : __('ui.outlet_closed')); ?>

                                <?php if($open): ?><i class="not-italic">&gt;</i><?php endif; ?>
                            </span>
                        </div>
                    </<?php echo e($tag); ?>>

                    <?php if(! $loop->last): ?>
                        
                        <div class="hidden bg-[#8d9397] md:block" aria-hidden="true"></div>
                    <?php endif; ?>
                <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
            </div>
        </div>
    </section>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.app', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\laragon\www\dinea\resources\views/home.blade.php ENDPATH**/ ?>
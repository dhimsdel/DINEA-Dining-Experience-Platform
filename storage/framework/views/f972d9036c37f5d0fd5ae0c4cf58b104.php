<?php
    $heroSlidesList = $heroSlides ?? [];
    $activeSlideCount = count(array_filter($heroSlidesList, fn (array $s): bool => ! empty($s['is_active'])));
    $firstActiveSlide = collect($heroSlidesList)->firstWhere('is_active', true) ?? ($heroSlidesList[0] ?? null);
    $previewBgUrl = $firstActiveSlide['url'] ?? '';
    $previewIsVideo = ($firstActiveSlide['media_type'] ?? 'image') === 'video';
    $uid = str_replace('.', '-', $routePrefix);
?>

<section id="hero-editor-card" class="mb-6 rounded-xl border border-slate-200 bg-white p-5 shadow-xs">
    <div class="flex flex-wrap items-start justify-between gap-3 border-b border-slate-100 pb-4">
        <div class="min-w-0">
            <h2 class="text-base font-bold text-[#14123f]">Hero Beranda Pelanggan</h2>
            <p class="mt-0.5 text-xs text-slate-500">Ubah judul, subjudul (opsional), dan slide foto atau video yang tampil di banner utama halaman pelanggan.</p>
        </div>
        <div class="flex flex-wrap items-center gap-2">
            <span class="rounded-lg bg-emerald-50 px-2.5 py-1 text-xs font-semibold text-emerald-700 tabular-nums"><?php echo e($activeSlideCount); ?>/<?php echo e(count($heroSlidesList)); ?> slide aktif</span>
            <span class="rounded-lg bg-indigo-50 px-2.5 py-1 text-xs font-semibold text-[#1f1d5c] tabular-nums">Interval <?php echo e($heroConfig['interval_seconds'] ?? 5); ?> dtk</span>
            <a href="<?php echo e(route('home')); ?>" target="_blank" rel="noopener"
               class="inline-flex items-center gap-1 rounded-lg border border-slate-200 bg-white px-3 py-1.5 text-xs font-semibold text-[#1f1d5c] transition hover:bg-slate-50">
                Lihat Beranda ↗
            </a>
            <form method="POST" action="<?php echo e(route($routePrefix . '.reset')); ?>"
                  data-confirm="Hapus semua media Hero saat ini? Anda dapat mengunggah gambar baru setelahnya.">
                <?php echo csrf_field(); ?>
                <button type="submit"
                        class="inline-flex items-center rounded-lg border border-rose-200 bg-rose-50/70 px-3 py-1.5 text-xs font-semibold text-rose-700 transition hover:bg-rose-100">
                    Hapus media Hero
                </button>
            </form>
        </div>
    </div>

    <div class="mt-5 grid items-start gap-5 lg:grid-cols-12">
        
        <div class="space-y-4 lg:col-span-6">
            
            <div class="relative grid min-h-[156px] place-items-center overflow-hidden rounded-xl border border-slate-200 bg-gradient-to-br from-[#21205c] via-[#49477f] to-[#8b7890] bg-cover bg-center p-5 text-center text-white"
                 <?php if(! $previewIsVideo && $previewBgUrl !== ''): ?> style="background-image: url('<?php echo e($previewBgUrl); ?>')" <?php endif; ?>>
                <?php if($previewIsVideo): ?>
                    <video src="<?php echo e($previewBgUrl); ?>" autoplay muted loop playsinline preload="metadata"
                           class="absolute inset-0 h-full w-full object-cover"></video>
                <?php endif; ?>
                <div class="absolute inset-0 bg-black/40"></div>
                <div class="relative z-10 max-w-md [text-shadow:0_1px_8px_rgba(0,0,0,.4)]">
                    <p id="<?php echo e($uid); ?>-preview-title" class="text-xl leading-tight font-bold tracking-tight sm:text-2xl">
                        <?php echo e($heroConfig['title_line_1'] ?? ''); ?><?php if(($heroConfig['title_line_1'] ?? '') !== '' && ($heroConfig['title_line_2'] ?? '') !== ''): ?><br><?php endif; ?><?php echo e($heroConfig['title_line_2'] ?? ''); ?>

                    </p>
                    <p id="<?php echo e($uid); ?>-preview-sub" class="mt-1.5 line-clamp-2 text-[11px] leading-snug text-white/90">
                        <?php echo e(str_replace(["\r\n", "\r", "\n"], ' ', (string) ($heroConfig['subtitle_id'] ?? ''))); ?>

                    </p>
                </div>
            </div>

            
            <form id="<?php echo e($uid); ?>-text-form" method="POST" action="<?php echo e(route($routePrefix . '.update')); ?>" class="space-y-3">
                <?php echo csrf_field(); ?>
                <?php echo method_field('PUT'); ?>
                <div class="grid gap-3 sm:grid-cols-2">
                    <label class="block text-xs font-semibold text-slate-600">
                        Judul baris 1 (opsional)
                        <input id="<?php echo e($uid); ?>-t1" name="title_line_1" maxlength="80"
                               value="<?php echo e(old('title_line_1', $heroConfig['title_line_1'] ?? '')); ?>"
                               placeholder="Kosongkan agar tampilan bersih"
                               class="mt-1 w-full rounded-lg border border-slate-200 bg-slate-50/70 px-3 py-2 text-xs text-slate-800 focus:border-[#1f1d5c] focus:bg-white focus:outline-none">
                    </label>
                    <label class="block text-xs font-semibold text-slate-600">
                        Judul baris 2 (opsional)
                        <input id="<?php echo e($uid); ?>-t2" name="title_line_2" maxlength="80"
                               value="<?php echo e(old('title_line_2', $heroConfig['title_line_2'] ?? 'Great Moments')); ?>"
                               placeholder="Great Moments"
                               class="mt-1 w-full rounded-lg border border-slate-200 bg-slate-50/70 px-3 py-2 text-xs text-slate-800 focus:border-[#1f1d5c] focus:bg-white focus:outline-none">
                    </label>
                </div>

                <div class="grid gap-3 sm:grid-cols-2">
                    <label class="block text-xs font-semibold text-slate-600">
                        Subjudul (Bahasa Indonesia, opsional)
                        <textarea id="<?php echo e($uid); ?>-sub-id" name="subtitle_id" rows="2" maxlength="350"
                                  placeholder="Kosongkan jika tidak ingin menampilkan subjudul"
                                  class="mt-1 w-full rounded-lg border border-slate-200 bg-slate-50/70 px-3 py-2 text-xs text-slate-800 focus:border-[#1f1d5c] focus:bg-white focus:outline-none"><?php echo e(old('subtitle_id', $heroConfig['subtitle_id'] ?? '')); ?></textarea>
                    </label>
                    <label class="block text-xs font-semibold text-slate-600">
                        Subjudul (English)
                        <textarea name="subtitle_en" rows="2" maxlength="350"
                                  placeholder="Opsional, default mengikuti ID bila kosong"
                                  class="mt-1 w-full rounded-lg border border-slate-200 bg-slate-50/70 px-3 py-2 text-xs text-slate-800 focus:border-[#1f1d5c] focus:bg-white focus:outline-none"><?php echo e(old('subtitle_en', $heroConfig['subtitle_en'] ?? '')); ?></textarea>
                    </label>
                </div>

                <div class="flex flex-wrap items-end justify-between gap-3 pt-1">
                    <label class="block w-44 text-xs font-semibold text-slate-600">
                        Interval slide (detik) *
                        <input name="interval_seconds" type="number" min="2" max="30" required
                               value="<?php echo e(old('interval_seconds', $heroConfig['interval_seconds'] ?? 5)); ?>"
                               class="mt-1 w-full rounded-lg border border-slate-200 bg-slate-50/70 px-3 py-2 text-xs text-slate-800 tabular-nums focus:border-[#1f1d5c] focus:bg-white focus:outline-none">
                    </label>
                    <button type="submit"
                            class="inline-flex items-center rounded-lg bg-[#1f1d5c] px-4 py-2 text-xs font-semibold text-white shadow-xs transition hover:bg-[#14123f]">
                        Simpan Teks Hero
                    </button>
                </div>
            </form>
        </div>

        
        <div class="space-y-3 lg:col-span-6">
            <form method="POST" action="<?php echo e(route($routePrefix . '.slides.store')); ?>" enctype="multipart/form-data"
                  class="rounded-xl border border-slate-200 bg-slate-50/80 p-3.5" data-crop-container>
                <?php echo csrf_field(); ?>
                <div class="flex flex-wrap items-center justify-between gap-2">
                    <p class="text-xs font-bold text-[#14123f]">Unggah foto atau video slide hero</p>
                    <span class="text-[11px] text-slate-500">JPG, PNG, WebP, MP4, WebM, MOV · maks. 50 MB</span>
                </div>
                <div class="mt-2.5 flex flex-col gap-2 sm:flex-row sm:items-center">
                    <input type="file" name="images[]" multiple accept="image/jpeg,image/png,image/webp,video/mp4,video/webm,video/quicktime" data-image-crop data-crop-ratio="16:9" data-crop-label="Slide hero" required
                           aria-label="Pilih foto atau video slide hero"
                           class="min-w-0 flex-1 text-xs file:mr-2.5 file:rounded-lg file:border-0 file:bg-white file:px-3 file:py-1.5 file:text-xs file:font-semibold file:text-[#1f1d5c] file:ring-1 file:ring-slate-200 hover:file:bg-indigo-50">
                    <button type="submit"
                            class="shrink-0 rounded-lg bg-[#1f1d5c] px-4 py-2 text-xs font-semibold text-white transition hover:bg-[#14123f]">
                        Unggah Slide
                    </button>
                </div>
                <p class="mt-1.5 text-[11px] text-slate-500" data-crop-status aria-live="polite">Foto akan disesuaikan sebelum diunggah; video tetap tanpa crop.</p>
            </form>

            <div class="max-h-[360px] overflow-y-auto rounded-xl border border-slate-200 bg-slate-50/50 p-3">
                <div class="grid grid-cols-1 gap-3 sm:grid-cols-2">
                    <?php $__currentLoopData = $heroSlidesList; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $slide): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                        <?php
                            $isSlideActive = ! empty($slide['is_active']);
                            $isSlideVideo = ($slide['media_type'] ?? 'image') === 'video';
                        ?>
                        <div class="flex flex-col overflow-hidden rounded-lg border bg-white transition <?php echo e($isSlideActive ? 'border-slate-200 shadow-2xs' : 'border-dashed border-slate-300 opacity-70'); ?>">
                            <div class="relative h-28 w-full bg-slate-900">
                                <?php if($isSlideVideo): ?>
                                    <video src="<?php echo e($slide['url']); ?>" autoplay muted loop playsinline preload="metadata" class="h-full w-full object-cover"></video>
                                <?php else: ?>
                                    <img src="<?php echo e($slide['url']); ?>" alt="<?php echo e($slide['label']); ?>" loading="lazy" class="h-full w-full object-cover">
                                <?php endif; ?>
                                <span class="absolute top-1.5 left-1.5 rounded px-1.5 py-0.5 text-[10px] font-semibold <?php echo e($isSlideActive ? 'bg-emerald-600/90 text-white' : 'bg-slate-700/85 text-white'); ?>">
                                    <?php echo e($isSlideActive ? 'Aktif' : 'Nonaktif'); ?>

                                </span>
                                <span class="absolute right-1.5 bottom-1.5 rounded bg-black/60 px-1.5 py-0.5 text-[10px] font-medium text-white">
                                    <?php echo e($isSlideVideo ? 'Video · ' : ''); ?>Unggahan
                                </span>
                            </div>
                            <div class="flex flex-1 flex-col justify-between gap-2 p-2">
                                <p class="truncate text-[11px] font-semibold text-slate-700" title="<?php echo e($slide['label']); ?>"><?php echo e($slide['label']); ?></p>
                                <div class="flex items-center justify-between gap-1.5 border-t border-slate-100 pt-1.5">
                                    <form method="POST" action="<?php echo e(route($routePrefix . '.slides.toggle', ['slideId' => $slide['id']])); ?>" class="flex-1">
                                        <?php echo csrf_field(); ?>
                                        <button type="submit"
                                                class="w-full rounded-md border px-2 py-1 text-[11px] font-semibold transition <?php echo e($isSlideActive ? 'border-slate-200 bg-slate-50 text-slate-700 hover:bg-slate-100' : 'border-indigo-200 bg-indigo-50 text-[#1f1d5c] hover:bg-indigo-100'); ?>">
                                            <?php echo e($isSlideActive ? 'Sembunyikan' : 'Aktifkan'); ?>

                                        </button>
                                    </form>
                                    <?php if($slide['source'] === 'upload'): ?>
                                        <form method="POST" action="<?php echo e(route($routePrefix . '.slides.destroy', ['slideId' => $slide['id']])); ?>"
                                              data-confirm="Hapus media slide '<?php echo e($slide['label']); ?>' secara permanen?">
                                            <?php echo csrf_field(); ?>
                                            <?php echo method_field('DELETE'); ?>
                                            <button type="submit"
                                                    class="rounded-md border border-rose-200 bg-rose-50 px-2 py-1 text-[11px] font-semibold text-rose-700 transition hover:bg-rose-100">
                                                Hapus
                                            </button>
                                        </form>
                                    <?php endif; ?>
                                </div>
                            </div>
                        </div>
                    <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                </div>
                <?php if($heroSlidesList === []): ?>
                    <p class="mt-3 rounded-lg border border-dashed border-slate-300 bg-white px-3 py-5 text-center text-xs text-slate-500">Belum ada media Hero. Unggah gambar agar banner pelanggan menampilkan foto.</p>
                <?php endif; ?>
            </div>
        </div>
    </div>
</section>

<script>
(() => {
    const t1 = document.getElementById(<?php echo \Illuminate\Support\Js::from($uid . '-t1')->toHtml() ?>);
    const t2 = document.getElementById(<?php echo \Illuminate\Support\Js::from($uid . '-t2')->toHtml() ?>);
    const subId = document.getElementById(<?php echo \Illuminate\Support\Js::from($uid . '-sub-id')->toHtml() ?>);
    const ctaId = document.getElementById(<?php echo \Illuminate\Support\Js::from($uid . '-cta-id')->toHtml() ?>);
    const pTitle = document.getElementById(<?php echo \Illuminate\Support\Js::from($uid . '-preview-title')->toHtml() ?>);
    const pSub = document.getElementById(<?php echo \Illuminate\Support\Js::from($uid . '-preview-sub')->toHtml() ?>);
    const pCta = document.getElementById(<?php echo \Illuminate\Support\Js::from($uid . '-preview-cta')->toHtml() ?>);
    if (!t1 || !pTitle) return;

    const sync = () => {
        const line1 = (t1.value || '').trim() || 'Good Food';
        const line2 = (t2?.value || '').trim();
        pTitle.textContent = '';
        pTitle.appendChild(document.createTextNode(line1));
        if (line2 !== '') {
            pTitle.appendChild(document.createElement('br'));
            pTitle.appendChild(document.createTextNode(line2));
        }
        if (pSub && subId) pSub.textContent = subId.value.replace(/\s+/g, ' ').trim();
        if (pCta && ctaId) pCta.textContent = ((ctaId.value || '').trim() || 'Reservasi Sekarang') + ' ↓';
    };

    [t1, t2, subId, ctaId].forEach((el) => el?.addEventListener('input', sync));
})();
</script>
<?php $__env->startPush('scripts'); ?>
    <script type="module" src="<?php echo e(asset('js/image-cropper.js')); ?>"></script>
<?php $__env->stopPush(); ?>
<?php /**PATH C:\laragon\www\dinea\resources\views/partials/backend-hero-editor.blade.php ENDPATH**/ ?>
<?php $current = app()->getLocale(); ?>
<div class="relative" data-lang-switcher translate="no">
    <button type="button" data-lang-toggle aria-haspopup="true" aria-expanded="false" aria-label="<?php echo e(__('manager.language')); ?>"
            class="flex cursor-pointer items-center gap-2 rounded-md px-1.5 py-1 text-slate-700 hover:bg-black/5">
        <?php echo $__env->make('partials.flag', ['code' => $current], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
        <span class="text-sm font-medium uppercase"><?php echo e($current); ?></span>
        <svg class="size-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 9l6 6 6-6"/></svg>
    </button>

    <ul data-lang-menu class="absolute top-full right-0 z-50 mt-2 hidden min-w-44 overflow-hidden rounded-lg bg-white py-1 shadow-lg ring-1 ring-black/5">
        <?php $__currentLoopData = ['id' => 'Indonesia', 'en' => 'English']; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $code => $name): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
            <li>
                <a href="<?php echo e(route('lang.switch', $code)); ?>"
                   class="flex items-center gap-3 px-4 py-2 text-sm text-slate-700 hover:bg-slate-100 <?php echo e($current === $code ? 'font-semibold text-slate-900' : ''); ?>">
                    <?php echo $__env->make('partials.flag', ['code' => $code], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
                    <?php echo e($name); ?>

                </a>
            </li>
        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
    </ul>
</div><?php /**PATH C:\laragon\www\dinea\resources\views/partials/lang-switcher.blade.php ENDPATH**/ ?>
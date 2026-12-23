<?php
    $activeOutletQuery = \App\Models\Outlet::where('is_active', true)->ordered();
    if (! auth()->user()?->hasRole('admin')) {
        app(\App\Services\OutletAccess::class)->scope($activeOutletQuery, auth()->user());
    }
    $activeOutlets = $activeOutletQuery->get(['outlets_id', 'name']);
    $currentOutlet = request('outlet');
    $hasValidSelection = is_scalar($currentOutlet)
        && ctype_digit((string) $currentOutlet)
        && $activeOutlets->contains('outlets_id', (int) $currentOutlet);
?>
<div class="mt-auto border-t border-slate-100 px-2.5 pt-4">
    <p class="text-[10px] font-semibold tracking-wider text-slate-400 uppercase"><?php echo e(__('portal.active_outlet')); ?></p>
    <?php if($activeOutlets->count() === 1): ?>
        <div class="mt-1.5 rounded-lg border border-slate-200 bg-slate-50/80 px-2.5 py-2 text-xs font-semibold text-slate-800">
            <?php echo e($activeOutlets->first()->name); ?>

        </div>
    <?php elseif($activeOutlets->count() > 1): ?>
        <form method="GET" action="<?php echo e(url()->current()); ?>" class="mt-1.5">
            <?php $__currentLoopData = request()->except('outlet', 'page'); $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $key => $val): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                <?php if(is_scalar($val)): ?>
                    <input type="hidden" name="<?php echo e($key); ?>" value="<?php echo e($val); ?>">
                <?php endif; ?>
            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
            <select name="outlet" onchange="this.form.submit()" aria-label="<?php echo e(__('portal.choose_active_outlet')); ?>"
                    class="w-full cursor-pointer rounded-lg border border-slate-200 bg-slate-50/80 px-2.5 py-2 text-xs font-semibold text-slate-800 transition hover:border-slate-300 hover:bg-white focus:border-[#21265d] focus:bg-white focus:outline-none">
                <option value=""><?php echo e(__('portal.all_outlets')); ?></option>
                <?php $__currentLoopData = $activeOutlets; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $navOutlet): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                    <option value="<?php echo e($navOutlet->outlets_id); ?>" <?php if($hasValidSelection && (string) $currentOutlet === (string) $navOutlet->outlets_id): echo 'selected'; endif; ?>>
                        <?php echo e($navOutlet->name); ?>

                    </option>
                <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
            </select>
        </form>
    <?php else: ?>
        <p class="mt-1.5 text-xs font-semibold text-slate-400"><?php echo e(__('portal.no_active_outlet')); ?></p>
    <?php endif; ?>
</div>
<?php /**PATH C:\laragon\www\dinea\resources\views/partials/backend-sidebar-outlet.blade.php ENDPATH**/ ?>
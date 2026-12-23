<?php $__env->startSection('title', __('admin.content_title')); ?>

<?php $__env->startSection('content'); ?>
    <?php echo $__env->make('partials.content-manager-workspace', [
        'portalKey' => 'admin',
        'pageTitle' => __('admin.content_title'),
        'outlets' => $outlets,
        'filters' => $filters,
        'contents' => $contents,
        'selected' => $selected,
        'editing' => $editing,
        'formOpen' => request()->boolean('create') || (bool) $editing,
        'heroConfig' => $heroConfig,
        'heroSlides' => $heroSlides,
        'indexRoute' => 'admin.content.index',
        'storeRoute' => 'admin.content.store',
        'updateRoute' => 'admin.content.update',
        'destroyRoute' => 'admin.content.destroy',
        'bulkDestroyRoute' => 'admin.content.bulk-destroy',
        'heroRoutePrefix' => 'admin.content.hero',
        'customTableStoreRoute' => 'admin.content.custom-tables.store',
        'customTableDestroyRoute' => 'admin.content.custom-tables.destroy',
        'customFloorPlanDestroyRoute' => 'admin.content.custom-floorplan.destroy',
    ], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.admin', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\laragon\www\dinea\resources\views/admin/content.blade.php ENDPATH**/ ?>
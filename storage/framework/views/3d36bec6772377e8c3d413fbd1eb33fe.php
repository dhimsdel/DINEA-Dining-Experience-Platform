<?php
    $currUser = auth()->user();
    $uName = $currUser?->name ?? ucfirst($portalRole ?? 'User');
    $uInitials = mb_strtoupper(mb_substr($uName, 0, 2));
    $uAvatar = $currUser?->avatar_url;
    $profUrl = route("{$portalRole}.profile.edit");
    $isProfActive = request()->routeIs("{$portalRole}.profile.*");
?>
<a href="<?php echo e($profUrl); ?>"
   title="Profil & Keamanan Akun (<?php echo e($uName); ?>)"
   class="group inline-flex shrink-0 items-center gap-2 rounded-full border p-1 text-xs font-semibold transition sm:py-1 sm:pr-3.5 sm:pl-1
          <?php echo e($isProfActive ? 'border-[#1f1d5c] bg-[#eef2ff] text-[#1f1d5c]' : 'border-slate-200 bg-slate-50/70 text-slate-700 hover:border-[#1f1d5c]/40 hover:bg-white'); ?>">
    <span translate="no" class="grid size-8 shrink-0 place-items-center overflow-hidden rounded-full bg-[#1f1d5c] text-[11px] font-bold text-white">
        <?php if($uAvatar): ?>
            <img src="<?php echo e($uAvatar); ?>" alt="<?php echo e($uName); ?>" class="size-full object-cover">
        <?php else: ?>
            <?php echo e($uInitials); ?>

        <?php endif; ?>
    </span>
    <span class="hidden max-w-[120px] truncate sm:inline"><?php echo e($uName); ?></span>
</a>
<?php /**PATH C:\laragon\www\dinea\resources\views/partials/backend-user-pill.blade.php ENDPATH**/ ?>
<!DOCTYPE html>
<html lang="<?php echo e(app()->getLocale()); ?>" class="scroll-smooth scroll-pt-20">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?php echo $__env->yieldContent('title', __('ui.site_title')); ?></title>
    <link rel="icon" type="image/png" href="<?php echo e(asset('images/dinea-favicon.png')); ?>">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <?php echo app('Illuminate\Foundation\Vite')(['resources/css/app.css', 'resources/js/app.js']); ?>
    <style>
        html { font-size: 16.5px; }
        body { font-size: 0.95rem; line-height: 1.5; }
    </style>
    <?php echo $__env->yieldPushContent('styles'); ?>
</head>
<body class="flex min-h-screen flex-col overflow-x-clip bg-white font-sans text-neutral-900 antialiased" style="background:#ffffff;">
        <header class="sticky top-0 z-50 h-20 bg-white" style="background:#ffffff;">
        <div class="flex h-full w-full items-center justify-between px-3 md:px-6">
            <a href="<?php echo e(route('home')); ?>"
               data-staff-login-trigger
               data-login-url="<?php echo e(route('login')); ?>"
               data-is-home="<?php echo e(request()->routeIs('home') ? '1' : '0'); ?>"
               class="flex shrink-0 items-center gap-3 select-none md:gap-4">
                <img src="<?php echo e(asset('images/NovoLogo.png')); ?>" alt="Novotel Hotels & Resorts" class="block h-6 w-auto shrink-0 md:h-11">
                <span class="h-8 w-px shrink-0 bg-[#cfd5d8] md:h-10"></span>
                <img src="<?php echo e(asset('images/IbisLogo.png')); ?>" alt="ibis" class="block h-7 w-auto shrink-0 md:h-12">
            </a>

            
            <button id="nav-toggle" type="button" aria-label="<?php echo e(__('ui.open_menu')); ?>" aria-expanded="false" aria-controls="main-nav"
                    class="grid size-10 place-items-center rounded-md text-neutral-800 hover:bg-black/5 md:hidden">
                <svg class="size-6" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true">
                    <path d="M4 7h16M4 12h16M4 17h16"/>
                </svg>
            </button>

            <nav id="main-nav" aria-label="<?php echo e(__('portal.nav_main')); ?>"
                 class="absolute inset-x-0 top-20 hidden flex-col gap-1 border-t border-black/5 bg-white px-4 pt-2 pb-5 text-base text-[#555] shadow-md
                        md:static md:flex md:flex-row md:items-center md:gap-10 md:border-0 md:bg-transparent md:p-0 md:text-[1.05rem] md:shadow-none">
                 <?php
                    $navLinks = [
                        ['key' => 'home',         'label' => __('ui.nav_home'),            'href' => route('home'),                    'active' => request()->routeIs('home')],
                        ['key' => 'restaurant',   'label' => __('ui.nav_restaurant'),      'href' => route('home') . '#pilih-restoran', 'active' => request()->routeIs('reservasi.*')],
                        ['key' => 'reservations', 'label' => __('ui.nav_my_reservations'), 'href' => route('guest.reservations'),      'active' => request()->routeIs('guest.*')],
                    ];
                    $locale = app()->getLocale();
                ?>

                <?php $__currentLoopData = $navLinks; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $link): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                    <a href="<?php echo e($link['href']); ?>"
                       data-nav-key="<?php echo e($link['key']); ?>"
                       class="relative w-fit py-2 transition-colors hover:text-neutral-900 md:py-1
                              after:absolute after:-bottom-0.5 after:left-0 after:h-0.5 after:w-full after:origin-left after:bg-neutral-900 after:transition-transform hover:after:scale-x-100
                              <?php echo e($link['active'] ? 'text-neutral-900 after:scale-x-100' : 'after:scale-x-0'); ?>">
                        <?php echo e($link['label']); ?>

                    </a>
                <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>

                <div class="relative mt-2 md:mt-0" id="lang-switcher" translate="no">
    <button type="button" id="lang-toggle" aria-haspopup="true" aria-expanded="false" aria-label="<?php echo e(__('ui.language')); ?>"
            class="flex cursor-pointer items-center gap-2 rounded-md px-1.5 py-1 text-neutral-800 hover:bg-black/5">
        <?php echo $__env->make('partials.flag', ['code' => $locale], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
        <span class="text-sm font-medium uppercase"><?php echo e($locale); ?></span>
        <svg class="size-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 9l6 6 6-6"/></svg>
    </button>

    <ul id="lang-menu" class="absolute top-full right-0 z-50 mt-2 hidden min-w-44 overflow-hidden rounded-lg bg-white py-1 shadow-lg ring-1 ring-black/5">
        <?php $__currentLoopData = ['id' => 'Indonesia', 'en' => 'English']; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $code => $name): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
            <li>
                <a href="<?php echo e(route('lang.switch', $code)); ?>"
                   class="flex items-center gap-3 px-4 py-2 text-sm text-neutral-700 hover:bg-neutral-100 <?php echo e($locale === $code ? 'font-semibold text-neutral-900' : ''); ?>">
                    <?php echo $__env->make('partials.flag', ['code' => $code], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
                    <?php echo e($name); ?>

                </a>
            </li>
        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
    </ul>
</div>
            </nav>
        </div>
    </header>

    <main class="flex-1"><?php echo $__env->yieldContent('content'); ?></main>

    <?php echo $__env->make('partials.site-footer', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>

    <script src="<?php echo e(asset('js/home.js')); ?>?v=2" defer></script>
    <?php echo $__env->yieldPushContent('scripts'); ?>
</body>
</html>
<?php /**PATH C:\laragon\www\dinea\resources\views/layouts/app.blade.php ENDPATH**/ ?>
<script setup lang="ts">
import { Head, Link } from '@inertiajs/vue3';

defineProps<{
    headline: string;
    description: string;
}>();
</script>

<template>
    <Head title="Eleazar Resendez">
        <meta name="description" :content="description" />
    </Head>

    <div class="grid min-h-screen place-items-center px-4 py-8 sm:px-8">
        <div class="rs-window w-full max-w-4xl">
            <header class="rs-window__titlebar px-4 py-2 sm:px-6">
                <Link href="/" class="rs-window__title" aria-current="page">eresendez</Link>
            </header>

            <main class="rs-window__body grid gap-6 px-6 py-12 sm:gap-8 sm:px-12 sm:py-20">
                <h1 class="landing-headline m-0">{{ headline }}</h1>
                <p class="landing-intro m-0 max-w-[52ch]">{{ description }}</p>
            </main>

            <footer class="landing-footer grid gap-3 px-6 py-4 sm:px-12">
                <nav aria-label="Social links" class="flex flex-wrap gap-x-5 gap-y-2">
                    <a href="https://github.com/eleazarbr" target="_blank" rel="noopener noreferrer">GitHub</a>
                    <a href="https://www.linkedin.com/in/eleazarbr/" target="_blank" rel="noopener noreferrer"
                        >LinkedIn</a
                    >
                </nav>
                <div class="flex flex-col gap-x-6 gap-y-2 sm:flex-row sm:items-baseline sm:justify-between">
                    <p class="m-0">Built with Laravel Rust for love of the craft and RetroStrap for nostalgia.</p>
                    <p class="m-0 sm:shrink-0 sm:text-right">&copy; 2026 Eleazar Resendez</p>
                </div>
            </footer>
        </div>
    </div>
</template>

<style scoped>
.landing-headline {
    max-inline-size: 24ch;
    font-size: clamp(1.75rem, 6vw, 3.25rem);
    line-height: 1.15;
}

.landing-intro {
    font-size: 1.125rem;
    line-height: 1.6;
}

.landing-footer {
    border-block-start: 1px solid var(--rs-border-color);
    font-size: var(--rs-font-size-2);
}
</style>

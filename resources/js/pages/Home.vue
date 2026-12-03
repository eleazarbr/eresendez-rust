<script setup lang="ts">
import { Head } from '@inertiajs/vue3';

defineProps<{ greeting: string }>();
</script>

<template>
    <Head :title="greeting" />
    <main class="grid min-h-screen place-items-center bg-stone-50 px-6 text-stone-900">
        <h1 class="text-center text-5xl font-semibold tracking-tight">{{ greeting }}</h1>
    </main>
</template>

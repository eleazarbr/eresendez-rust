<script setup lang="ts">
defineProps<{
    error: {
        status: number;
        message: string;
    };
}>();
</script>

<template>
    <main class="grid min-h-screen place-items-center bg-stone-50 px-6 text-stone-900">
        <div class="text-center">
            <h1 class="text-4xl font-semibold">{{ error.status }}</h1>
            <p class="mt-2">{{ error.message }}</p>
        </div>
    </main>
</template>

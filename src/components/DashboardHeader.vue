<template>
    <Toolbar class="border-none px-5 py-3">
        <template #start>

            <span>Current Phase:</span>

            <Tag value="DUX" severity="success" rounded />

        </template>
        
        <template #end>
            <Avatar icon="pi pi-user" shape="circle" size="large" class="bg-black text-white" />


        </template>
    </Toolbar>

    <Divider class="m-0" />
</template>

<script setup>
import Toolbar from 'primevue/toolbar'
import Avatar from 'primevue/avatar'
import Tag from 'primevue/tag'
import Divider from 'primevue/divider'
</script>
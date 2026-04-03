<template>
  <v-app>
    <!-- Sidebar -->
    <v-navigation-drawer v-model="drawer" :rail="rail" permanent>
      <v-list-item
        title="ERP Mini"
        nav
        class="py-4"
      >
        <template #append>
          <v-btn
            :icon="rail ? 'mdi-chevron-right' : 'mdi-chevron-left'"
            variant="text"
            @click="rail = !rail"
          />
        </template>
      </v-list-item>

      <v-divider />

      <v-list density="compact" nav>
        <v-list-item
          v-for="item in navItems"
          :key="item.to"
          :to="item.to"
          :prepend-icon="item.icon"
          :title="item.title"
          rounded="lg"
        />
      </v-list>

      <template #append>
        <v-divider />
        <v-list density="compact" nav class="py-2">
          <v-list-item
            prepend-icon="mdi-account-circle-outline"
            :title="auth.user?.full_name || auth.user?.username"
            :subtitle="auth.user?.role"
          />
          <v-list-item
            prepend-icon="mdi-logout"
            title="Logout"
            rounded="lg"
            @click="handleLogout"
          />
        </v-list>
      </template>
    </v-navigation-drawer>

    <!-- Top Bar -->
    <v-app-bar elevation="0" border="b">
      <v-app-bar-title>{{ currentPageTitle }}</v-app-bar-title>
    </v-app-bar>

    <!-- Main Content -->
    <v-main>
      <v-container fluid class="pa-6">
        <router-view />
      </v-container>
    </v-main>
  </v-app>
</template>

<script setup>
import { ref, computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useAuthStore } from '../stores/auth'

const router = useRouter()
const route = useRoute()
const auth = useAuthStore()

const drawer = ref(true)
const rail = ref(false)

const navItems = [
  { title: 'Dashboard', icon: 'mdi-view-dashboard-outline', to: '/dashboard' },
  { title: 'Inventory', icon: 'mdi-package-variant-closed', to: '/inventory' },
  { title: 'Purchase Orders', icon: 'mdi-cart-outline', to: '/purchase-orders' },
  { title: 'HR', icon: 'mdi-account-group-outline', to: '/hr' },
  { title: 'Reports', icon: 'mdi-file-chart-outline', to: '/reports' },
]

const currentPageTitle = computed(() => {
  return navItems.find(i => route.path.startsWith(i.to))?.title || 'ERP Mini'
})

function handleLogout() {
  auth.logout()
  router.push('/login')
}
</script>
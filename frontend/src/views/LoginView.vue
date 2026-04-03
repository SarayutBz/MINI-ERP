<template>
  <v-app>
    <v-main class="bg-grey-lighten-3">
      <v-container class="fill-height" fluid>
        <v-row align="center" justify="center">
          <v-col cols="12" sm="8" md="4">

            <v-card rounded="lg" elevation="2" class="pa-2">
              <v-card-title class="text-h5 font-weight-bold text-center pt-6 pb-2">
                ERP Mini
              </v-card-title>
              <v-card-subtitle class="text-center pb-4">
                Sign in to continue
              </v-card-subtitle>

              <v-card-text>
                <!-- Error alert -->
                <v-alert
                  v-if="errorMsg"
                  type="error"
                  variant="tonal"
                  class="mb-4"
                  density="compact"
                >
                  {{ errorMsg }}
                </v-alert>

                <v-form ref="formRef" @submit.prevent="handleLogin">
                  <v-text-field
                    v-model="form.username"
                    label="Username"
                    prepend-inner-icon="mdi-account-outline"
                    variant="outlined"
                    density="comfortable"
                    class="mb-3"
                    :rules="[v => !!v || 'Username is required']"
                    :disabled="loading"
                  />

                  <v-text-field
                    v-model="form.password"
                    label="Password"
                    prepend-inner-icon="mdi-lock-outline"
                    :append-inner-icon="showPassword ? 'mdi-eye-off' : 'mdi-eye'"
                    :type="showPassword ? 'text' : 'password'"
                    variant="outlined"
                    density="comfortable"
                    class="mb-4"
                    :rules="[v => !!v || 'Password is required']"
                    :disabled="loading"
                    @click:append-inner="showPassword = !showPassword"
                  />

                  <v-btn
                    type="submit"
                    color="primary"
                    size="large"
                    block
                    :loading="loading"
                  >
                    Sign In
                  </v-btn>
                </v-form>
              </v-card-text>
            </v-card>

          </v-col>
        </v-row>
      </v-container>
    </v-main>
  </v-app>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '../stores/auth'

const router = useRouter()
const auth = useAuthStore()

const formRef = ref(null)
const loading = ref(false)
const errorMsg = ref('')
const showPassword = ref(false)

const form = reactive({
  username: '',
  password: '',
})

async function handleLogin() {
  errorMsg.value = ''
  const { valid } = await formRef.value.validate()
  if (!valid) return

  loading.value = true
  try {
    await auth.login(form.username, form.password)
    router.push('/')
  } catch (err) {
    errorMsg.value = err.response?.data?.message || 'Login failed. Please try again.'
  } finally {
    loading.value = false
  }
}
</script>
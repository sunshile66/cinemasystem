<template>
  <div class="auth-page">
    <div class="auth-card">
      <div class="auth-header">
        <div class="auth-logo">
          <el-icon :size="36" color="#409eff"><VideoPlay /></el-icon>
          <span>CineVault</span>
        </div>
        <h2>欢迎回来</h2>
        <p>登录您的账户继续使用</p>
      </div>

      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-position="top"
        size="large"
        class="auth-form"
        @submit.prevent="handleLogin"
      >
        <el-form-item prop="username">
          <el-input
            v-model="form.username"
            placeholder="请输入用户名"
            :prefix-icon="User"
            clearable
          />
        </el-form-item>

        <el-form-item prop="password">
          <el-input
            v-model="form.password"
            type="password"
            placeholder="请输入密码"
            :prefix-icon="Lock"
            show-password
            @keyup.enter="handleLogin"
          />
        </el-form-item>

        <div class="form-options">
          <el-checkbox v-model="rememberMe" label="记住我" size="small" />
          <a href="#" class="forgot-link">忘记密码？</a>
        </div>

        <el-form-item>
          <el-button
            type="primary"
            native-type="submit"
            class="submit-btn"
            :loading="loading"
            round
          >
            {{ loading ? '登录中...' : '登录' }}
          </el-button>
        </el-form-item>
      </el-form>

      <div class="auth-footer">
        <span>还没有账户？</span>
        <router-link to="/register" class="link">立即注册</router-link>
      </div>

      <el-divider>
        <span class="divider-text">其他登录方式</span>
      </el-divider>

      <div class="social-login">
        <el-button circle size="large" class="social-btn wechat">
          <el-icon :size="22"><ChatDotSquare /></el-icon>
        </el-button>
        <el-button circle size="large" class="social-btn weibo">
          <el-icon :size="22"><Share /></el-icon>
        </el-button>
        <el-button circle size="large" class="social-btn qq">
          <el-icon :size="22"><Message /></el-icon>
        </el-button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage, type FormInstance, type FormRules } from 'element-plus'
import {
  User,
  Lock,
  VideoPlay,
  ChatDotSquare,
  Share,
  Message
} from '@element-plus/icons-vue'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()

const formRef = ref<FormInstance>()
const loading = ref(false)
const rememberMe = ref(false)

const form = reactive({
  username: '',
  password: ''
})

const rules: FormRules = {
  username: [
    { required: true, message: '请输入用户名', trigger: 'blur' },
    { min: 3, max: 20, message: '用户名长度为 3-20 个字符', trigger: 'blur' }
  ],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' },
    { min: 6, max: 30, message: '密码长度为 6-30 个字符', trigger: 'blur' }
  ]
}

async function handleLogin() {
  if (!formRef.value) return

  const valid = await formRef.value.validate().catch(() => false)
  if (!valid) return

  loading.value = true
  try {
    await userStore.login(form.username, form.password)
    ElMessage.success('登录成功')

    // Redirect to the page the user was trying to access, or home
    const redirect = (route.query.redirect as string) || '/'
    router.push(redirect)
  } catch (err: any) {
    const message = err?.response?.data?.message || err?.message || '登录失败，请检查用户名和密码'
    ElMessage.error(message)
  } finally {
    loading.value = false
  }
}
</script>

<style lang="scss" scoped>
.auth-page {
  min-height: calc(100vh - 200px);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
  margin: -20px;
  background: linear-gradient(135deg, #f5f7fa 0%, #e4e7ed 100%);
}

.auth-card {
  width: 100%;
  max-width: 420px;
  background: #fff;
  border-radius: 16px;
  padding: 40px;
  box-shadow: 0 4px 24px rgba(0, 0, 0, 0.08);

  @media (max-width: 480px) {
    padding: 32px 20px;
  }
}

.auth-header {
  text-align: center;
  margin-bottom: 32px;

  .auth-logo {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    font-size: 24px;
    font-weight: 700;
    color: #303133;
    margin-bottom: 16px;
  }

  h2 {
    font-size: 24px;
    font-weight: 600;
    margin: 0 0 6px;
  }

  p {
    font-size: 14px;
    color: #909399;
    margin: 0;
  }
}

.auth-form {
  .form-options {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 18px;

    .forgot-link {
      font-size: 13px;
      color: #409eff;
      text-decoration: none;

      &:hover {
        text-decoration: underline;
      }
    }
  }

  .submit-btn {
    width: 100%;
    height: 44px;
    font-size: 16px;
  }
}

.auth-footer {
  text-align: center;
  margin-top: 20px;
  font-size: 14px;
  color: #909399;

  .link {
    color: #409eff;
    text-decoration: none;
    margin-left: 4px;
    font-weight: 500;

    &:hover {
      text-decoration: underline;
    }
  }
}

.divider-text {
  color: #c0c4cc;
  font-size: 13px;
}

.social-login {
  display: flex;
  justify-content: center;
  gap: 20px;
  margin-top: 16px;

  .social-btn {
    width: 44px;
    height: 44px;
    border: 1px solid #e4e7ed;

    &.wechat:hover {
      color: #67c23a;
      border-color: #67c23a;
    }
    &.weibo:hover {
      color: #e6a23c;
      border-color: #e6a23c;
    }
    &.qq:hover {
      color: #409eff;
      border-color: #409eff;
    }
  }
}
</style>

<template>
  <div class="profile-page">
    <div class="page-title">
      <h2>个人信息</h2>
      <p class="page-subtitle">查看和编辑您的个人资料</p>
    </div>

    <el-skeleton v-if="loading" animated :rows="6" />

    <div v-else class="profile-content">
      <!-- Avatar section -->
      <div class="avatar-section">
        <div class="avatar-upload">
          <el-avatar :size="88" :src="form.avatar">
            <el-icon :size="40"><UserFilled /></el-icon>
          </el-avatar>
          <div class="avatar-actions">
            <el-upload
              ref="uploadRef"
              class="avatar-uploader"
              action="/api/v1/upload/avatar"
              :show-file-list="false"
              :headers="uploadHeaders"
              :on-success="handleAvatarSuccess"
              :on-error="handleAvatarError"
              :before-upload="beforeAvatarUpload"
              accept="image/*"
            >
              <el-button size="small" type="primary" plain>
                <el-icon><Upload /></el-icon>
                更换头像
              </el-button>
            </el-upload>
            <p class="upload-hint">支持 JPG、PNG 格式，不超过 2MB</p>
          </div>
        </div>
      </div>

      <!-- VIP Status Card -->
      <div v-if="userStore.isVip" class="vip-status-card">
        <div class="vip-status-left">
          <el-icon :size="28" color="#f5a623"><Medal /></el-icon>
          <div>
            <div class="vip-status-title">
              VIP{{ userStore.vipLevel }} 会员
            </div>
            <div class="vip-status-desc">
              享受 {{ (userStore.vipDiscount * 10).toFixed(1) }} 折优惠
            </div>
          </div>
        </div>
        <el-tag type="warning" effect="dark" size="large" round>
          {{ userStore.vipLevel === 0 ? '普通会员' : `VIP ${userStore.vipLevel}` }}
        </el-tag>
      </div>

      <!-- Form -->
      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-width="80px"
        label-position="left"
        class="profile-form"
      >
        <el-form-item label="用户名">
          <el-input
            v-model="form.username"
            disabled
            class="disabled-input"
          />
          <span class="form-item-tip">用户名不可修改</span>
        </el-form-item>

        <el-form-item label="昵称" prop="nickname">
          <el-input
            v-model="form.nickname"
            placeholder="请输入昵称"
            maxlength="20"
            show-word-limit
            clearable
          />
        </el-form-item>

        <el-form-item label="邮箱" prop="email">
          <el-input
            v-model="form.email"
            placeholder="请输入邮箱地址"
            clearable
          />
        </el-form-item>

        <el-form-item label="手机号" prop="phone">
          <el-input
            v-model="form.phone"
            placeholder="请输入手机号"
            maxlength="11"
            show-word-limit
            clearable
          />
        </el-form-item>

        <el-form-item label="角色">
          <el-tag :type="roleTagType" size="default">
            {{ roleLabel }}
          </el-tag>
        </el-form-item>

        <el-form-item label="余额">
          <span class="info-value balance">
            <span class="currency">¥</span>
            {{ userStore.balance.toFixed(2) }}
          </span>
        </el-form-item>

        <el-form-item label="积分">
          <span class="info-value points">
            {{ userStore.points }}
            <span class="unit">积分</span>
          </span>
        </el-form-item>

        <el-form-item label="注册时间">
          <span class="info-value date">
            {{ formattedCreatedAt }}
          </span>
        </el-form-item>

        <el-form-item>
          <el-button
            type="primary"
            :loading="saving"
            :disabled="!hasChanges"
            @click="handleSave"
          >
            <el-icon><Check /></el-icon>
            保存修改
          </el-button>
          <el-button
            v-if="hasChanges"
            @click="handleReset"
          >
            重置
          </el-button>
        </el-form-item>
      </el-form>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'
import { ElMessage, type FormInstance, type FormRules, type UploadProps } from 'element-plus'
import { UserFilled, Upload, Medal, Check } from '@element-plus/icons-vue'
import { useUserStore } from '@/stores/user'
import { userApi } from '@/api/user'

const userStore = useUserStore()

const loading = ref(false)
const saving = ref(false)
const formRef = ref<FormInstance>()

// Track original values to detect changes
const originalForm = ref({
  nickname: '',
  email: '',
  phone: '',
  avatar: ''
})

const form = reactive({
  username: '',
  nickname: '',
  email: '',
  phone: '',
  avatar: ''
})

const rules: FormRules = {
  nickname: [
    { required: true, message: '请输入昵称', trigger: 'blur' },
    { min: 2, max: 20, message: '昵称长度为 2-20 个字符', trigger: 'blur' }
  ],
  email: [
    { type: 'email', message: '请输入正确的邮箱格式', trigger: 'blur' }
  ],
  phone: [
    {
      pattern: /^1[3-9]\d{9}$/,
      message: '请输入正确的手机号',
      trigger: 'blur'
    }
  ]
}

const hasChanges = computed(() => {
  return (
    form.nickname !== originalForm.value.nickname ||
    form.email !== originalForm.value.email ||
    form.phone !== originalForm.value.phone ||
    form.avatar !== originalForm.value.avatar
  )
})

const formattedCreatedAt = computed(() => {
  const date = userStore.userInfo?.createdAt
  if (!date) return '-'
  try {
    return new Date(date).toLocaleString('zh-CN', {
      year: 'numeric',
      month: '2-digit',
      day: '2-digit',
      hour: '2-digit',
      minute: '2-digit'
    })
  } catch {
    return date
  }
})

const roleLabel = computed(() => {
  switch (userStore.userInfo?.role) {
    case 'ADMIN': return '管理员'
    case 'CINEMA_ADMIN': return '影院管理员'
    default: return '普通用户'
  }
})

const roleTagType = computed(() => {
  switch (userStore.userInfo?.role) {
    case 'ADMIN': return 'danger'
    case 'CINEMA_ADMIN': return 'warning'
    default: return 'info'
  }
})

const uploadHeaders = computed(() => ({
  Authorization: `Bearer ${userStore.token}`
}))

function loadProfile() {
  const info = userStore.userInfo
  if (!info) return

  form.username = info.username || ''
  form.nickname = info.nickname || ''
  form.email = info.email || ''
  form.phone = info.phone || ''
  form.avatar = info.avatar || ''

  originalForm.value = {
    nickname: info.nickname || '',
    email: info.email || '',
    phone: info.phone || '',
    avatar: info.avatar || ''
  }
}

function handleReset() {
  form.nickname = originalForm.value.nickname
  form.email = originalForm.value.email
  form.phone = originalForm.value.phone
  form.avatar = originalForm.value.avatar
}

async function handleSave() {
  if (!formRef.value) return

  try {
    await formRef.value.validate()
  } catch {
    ElMessage.warning('请检查表单中的错误')
    return
  }

  saving.value = true
  try {
    const updateData: { nickname?: string; email?: string; phone?: string; avatar?: string } = {}
    if (form.nickname !== originalForm.value.nickname) updateData.nickname = form.nickname
    if (form.email !== originalForm.value.email) updateData.email = form.email
    if (form.phone !== originalForm.value.phone) updateData.phone = form.phone
    if (form.avatar !== originalForm.value.avatar) updateData.avatar = form.avatar

    await userApi.updateUserProfile(updateData)

    // Refresh user info from server
    await userStore.fetchUserInfo()

    // Update original values
    originalForm.value = {
      nickname: form.nickname,
      email: form.email,
      phone: form.phone,
      avatar: form.avatar
    }

    ElMessage.success('个人信息更新成功')
  } catch {
    ElMessage.error('更新失败，请稍后再试')
  } finally {
    saving.value = false
  }
}

function beforeAvatarUpload(file: File) {
  const isImage = file.type.startsWith('image/')
  const isLt2M = file.size / 1024 / 1024 < 2

  if (!isImage) {
    ElMessage.error('只能上传图片文件')
    return false
  }
  if (!isLt2M) {
    ElMessage.error('图片大小不能超过 2MB')
    return false
  }
  return true
}

function handleAvatarSuccess(response: any) {
  const url = response?.data?.url || response?.url
  if (url) {
    form.avatar = url
    ElMessage.success('头像上传成功')
  }
}

function handleAvatarError() {
  ElMessage.error('头像上传失败，请稍后再试')
}

onMounted(() => {
  loading.value = true
  // Ensure user info is loaded
  userStore.fetchUserInfo().finally(() => {
    loadProfile()
    loading.value = false
  })
})
</script>

<style lang="scss" scoped>
.profile-page {
  .page-title {
    margin-bottom: 28px;

    h2 {
      font-size: 22px;
      font-weight: 700;
      color: #303133;
      margin: 0 0 4px;
    }

    .page-subtitle {
      font-size: 14px;
      color: #909399;
      margin: 0;
    }
  }
}

.profile-content {
  max-width: 600px;
}

// Avatar section
.avatar-section {
  margin-bottom: 24px;
  padding-bottom: 24px;
  border-bottom: 1px solid #ebeef5;
}

.avatar-upload {
  display: flex;
  align-items: center;
  gap: 20px;

  .el-avatar {
    border: 3px solid #e4e7ed;
    flex-shrink: 0;
  }

  .avatar-actions {
    .upload-hint {
      font-size: 12px;
      color: #c0c4cc;
      margin: 6px 0 0;
    }
  }
}

// VIP status card
.vip-status-card {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: linear-gradient(135deg, #fff8e1, #fff3cd);
  border: 1px solid #ffe082;
  border-radius: 10px;
  padding: 16px 20px;
  margin-bottom: 24px;

  .vip-status-left {
    display: flex;
    align-items: center;
    gap: 12px;

    .vip-status-title {
      font-size: 16px;
      font-weight: 600;
      color: #e6a23c;
    }

    .vip-status-desc {
      font-size: 13px;
      color: #909399;
    }
  }
}

// Form
.profile-form {
  :deep(.el-form-item__label) {
    font-weight: 500;
    color: #606266;
  }

  .form-item-tip {
    font-size: 12px;
    color: #c0c4cc;
    margin-left: 8px;
  }

  .info-value {
    font-size: 15px;
    color: #303133;

    &.balance {
      color: #f56c6c;
      font-weight: 600;
      font-size: 18px;

      .currency {
        font-size: 14px;
      }
    }

    &.points {
      color: #e6a23c;
      font-weight: 600;

      .unit {
        font-size: 12px;
        color: #909399;
        font-weight: 400;
        margin-left: 4px;
      }
    }

    &.date {
      color: #909399;
    }
  }

  .disabled-input {
    :deep(.el-input__inner) {
      color: #c0c4cc;
      -webkit-text-fill-color: #c0c4cc;
    }
  }
}
</style>

<template>
  <div class="messages-page">
    <div class="page-title">
      <div class="title-row">
        <div>
          <h2>消息中心</h2>
          <p class="page-subtitle">查看您的系统通知和消息</p>
        </div>
        <el-button
          v-if="unreadTotal > 0"
          type="primary"
          plain
          size="default"
          :loading="markingAll"
          @click="handleMarkAllRead"
        >
          <el-icon><Select /></el-icon>
          全部标为已读
        </el-button>
      </div>
    </div>

    <!-- Loading -->
    <el-skeleton v-if="loading" animated :count="4" class="messages-skeleton" />

    <!-- Empty state -->
    <el-empty
      v-else-if="messages.length === 0"
      description="暂无消息"
      :image-size="100"
    />

    <!-- Message list -->
    <div v-else class="message-list">
      <div
        v-for="msg in messages"
        :key="msg.id"
        class="message-item"
        :class="{ 'is-unread': !msg.isRead }"
        @click="handleClickMessage(msg)"
      >
        <!-- Dot indicator -->
        <div class="message-dot">
          <span v-if="!msg.isRead" class="unread-dot" />
        </div>

        <!-- Icon -->
        <div class="message-icon" :class="`msg-type-${msg.type.toLowerCase()}`">
          <el-icon :size="18">
            <Bell v-if="msg.type === 'SYSTEM'" />
            <Tickets v-else-if="msg.type === 'ORDER'" />
            <Present v-else-if="msg.type === 'PROMOTION'" />
            <Medal v-else-if="msg.type === 'VIP'" />
            <Message v-else />
          </el-icon>
        </div>

        <!-- Content -->
        <div class="message-content">
          <div class="message-header">
            <span class="message-title">{{ msg.title }}</span>
            <el-tag
              :type="typeTagColor(msg.type)"
              size="small"
              effect="plain"
              class="message-type-tag"
            >
              {{ typeLabel(msg.type) }}
            </el-tag>
          </div>
          <div class="message-body">
            {{ msg.content }}
          </div>
          <div class="message-time">
            {{ formatTime(msg.createdAt) }}
          </div>
        </div>

        <!-- Mark read button -->
        <div v-if="!msg.isRead" class="message-action">
          <el-button
            text
            type="primary"
            size="small"
            @click.stop="handleMarkRead(msg)"
          >
            标为已读
          </el-button>
        </div>
      </div>
    </div>

    <!-- Pagination -->
    <div v-if="total > pageSize" class="pagination-wrapper">
      <el-pagination
        v-model:current-page="page"
        :page-size="pageSize"
        :total="total"
        layout="total, prev, pager, next"
        @current-change="loadMessages"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  Bell,
  Tickets,
  Present,
  Medal,
  Message,
  Select
} from '@element-plus/icons-vue'
import { userApi, type MessageItem } from '@/api/user'

const loading = ref(false)
const markingAll = ref(false)
const messages = ref<MessageItem[]>([])
const total = ref(0)
const unreadTotal = ref(0)
const page = ref(1)
const pageSize = ref(10)

function typeLabel(type: string): string {
  switch (type) {
    case 'SYSTEM': return '系统通知'
    case 'ORDER': return '订单消息'
    case 'PROMOTION': return '优惠促销'
    case 'VIP': return '会员消息'
    default: return type
  }
}

function typeTagColor(type: string): '' | 'success' | 'warning' | 'danger' | 'info' {
  switch (type) {
    case 'SYSTEM': return 'info'
    case 'ORDER': return ''
    case 'PROMOTION': return 'danger'
    case 'VIP': return 'warning'
    default: return 'info'
  }
}

function formatTime(dateStr: string): string {
  if (!dateStr) return ''
  try {
    const d = new Date(dateStr)
    const now = new Date()
    const diffMs = now.getTime() - d.getTime()
    const diffMins = Math.floor(diffMs / 60000)
    const diffHours = Math.floor(diffMs / 3600000)
    const diffDays = Math.floor(diffMs / 86400000)

    if (diffMins < 1) return '刚刚'
    if (diffMins < 60) return `${diffMins} 分钟前`
    if (diffHours < 24) return `${diffHours} 小时前`
    if (diffDays < 30) return `${diffDays} 天前`

    return d.toLocaleDateString('zh-CN', {
      year: 'numeric',
      month: '2-digit',
      day: '2-digit'
    })
  } catch {
    return dateStr
  }
}

async function loadMessages() {
  loading.value = true
  try {
    const res = await userApi.getMessages({
      page: page.value,
      pageSize: pageSize.value
    })
    messages.value = res.records || []
    total.value = res.total || 0

    // Count unread messages in current view
    unreadTotal.value = res.records?.filter((m) => !m.isRead).length ?? 0
  } catch {
    messages.value = []
    total.value = 0
  } finally {
    loading.value = false
  }
}

async function handleMarkRead(msg: MessageItem) {
  try {
    await userApi.markMessageRead(msg.id)
    msg.isRead = true
    ElMessage.success('已标为已读')
  } catch {
    ElMessage.error('操作失败')
  }
}

async function handleMarkAllRead() {
  try {
    await ElMessageBox.confirm('确定要将所有消息标为已读吗？', '确认', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'info'
    })
  } catch {
    return // user cancelled
  }

  markingAll.value = true
  try {
    await userApi.markAllMessagesRead()
    // Update all messages in current view
    messages.value.forEach((msg) => {
      msg.isRead = true
    })
    unreadTotal.value = 0
    ElMessage.success('已全部标为已读')
  } catch {
    ElMessage.error('操作失败')
  } finally {
    markingAll.value = false
  }
}

function handleClickMessage(msg: MessageItem) {
  if (!msg.isRead) {
    handleMarkRead(msg)
  }
}

onMounted(() => {
  loadMessages()
})
</script>

<style lang="scss" scoped>
.messages-page {
  .page-title {
    margin-bottom: 20px;

    .title-row {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
    }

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

.messages-skeleton {
  padding: 16px 0;
}

// Message list
.message-list {
  display: flex;
  flex-direction: column;
}

.message-item {
  display: flex;
  align-items: flex-start;
  gap: 12px;
  padding: 16px 0;
  border-bottom: 1px solid #f2f3f5;
  cursor: pointer;
  transition: background-color 0.15s;

  &:hover {
    background-color: #fafbfc;
    margin: 0 -20px;
    padding-left: 20px;
    padding-right: 20px;
    border-radius: 8px;
  }

  &.is-unread {
    background-color: #f0f7ff;

    &:hover {
      background-color: #e6f1fc;
    }
  }
}

.message-dot {
  width: 20px;
  flex-shrink: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  padding-top: 6px;

  .unread-dot {
    width: 8px;
    height: 8px;
    border-radius: 50%;
    background-color: #409eff;
    display: inline-block;
  }
}

.message-icon {
  width: 36px;
  height: 36px;
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  color: #fff;

  &.msg-type-system {
    background: #909399;
  }

  &.msg-type-order {
    background: #409eff;
  }

  &.msg-type-promotion {
    background: #f56c6c;
  }

  &.msg-type-vip {
    background: #e6a23c;
  }
}

.message-content {
  flex: 1;
  min-width: 0;
}

.message-header {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;

  .message-title {
    font-size: 15px;
    font-weight: 600;
    color: #303133;

    .is-unread & {
      color: #1d2129;
    }
  }

  .message-type-tag {
    flex-shrink: 0;
  }
}

.message-body {
  font-size: 13px;
  color: #606266;
  line-height: 1.6;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
  margin-bottom: 6px;
}

.message-time {
  font-size: 12px;
  color: #c0c4cc;
}

.message-action {
  flex-shrink: 0;
  padding-top: 2px;
}

.pagination-wrapper {
  display: flex;
  justify-content: center;
  margin-top: 24px;
}
</style>

<template>
  <div class="ai-chat-page">
    <div class="ai-chat-layout">
      <!-- ==================== LEFT PANEL: Popular Recommendations ==================== -->
      <aside class="popular-panel">
        <div class="popular-header">
          <div class="popular-header-icon">
            <el-icon :size="22"><TrendCharts /></el-icon>
          </div>
          <div class="popular-header-text">
            <h2 class="popular-title">热门推荐</h2>
            <p class="popular-subtitle">大家都在看</p>
          </div>
        </div>

        <div class="popular-list" v-loading="popularLoading">
          <TransitionGroup name="card-list">
            <div
              v-for="movie in popularMovies"
              :key="movie.id"
              class="movie-card"
              @click="goToMovie(movie.id)"
            >
              <div class="movie-card-poster">
                <el-image
                  :src="movie.coverUrl"
                  fit="cover"
                  class="poster-img"
                  lazy
                >
                  <template #error>
                    <div class="poster-placeholder">
                      <el-icon :size="36"><Film /></el-icon>
                    </div>
                  </template>
                </el-image>
                <div class="poster-overlay">
                  <el-icon :size="28"><VideoPlay /></el-icon>
                </div>
              </div>
              <div class="movie-card-info">
                <h3 class="movie-card-title" :title="movie.title">{{ movie.title }}</h3>
                <div class="movie-card-meta">
                  <div class="movie-rating">
                    <el-icon class="rating-star"><StarFilled /></el-icon>
                    <span class="rating-value">{{ movie.avgRating?.toFixed(1) || '-' }}</span>
                  </div>
                  <span class="movie-genre" v-if="movie.genre?.length">
                    {{ movie.genre[0] }}
                  </span>
                </div>
                <div class="movie-card-actions">
                  <el-button
                    size="small"
                    round
                    :type="wantStatuses[movie.id] ? 'primary' : 'default'"
                    :icon="wantStatuses[movie.id] ? StarFilled : Star"
                    class="want-btn"
                    @click.stop="toggleWant(movie)"
                    :loading="wantLoading[movie.id]"
                  >
                    {{ wantStatuses[movie.id] ? '已想看' : '想看' }}
                    <span v-if="movie.wantCount" class="want-count">{{ movie.wantCount }}</span>
                  </el-button>
                </div>
              </div>
            </div>
          </TransitionGroup>

          <el-empty
            v-if="!popularLoading && popularMovies.length === 0"
            description="暂无推荐"
            :image-size="80"
          />
        </div>
      </aside>

      <!-- ==================== RIGHT PANEL: Chat Interface ==================== -->
      <main class="chat-panel">
        <!-- Chat Header -->
        <header class="chat-header">
          <div class="chat-header-left">
            <div class="ai-logo">
              <svg class="deepseek-svg" viewBox="0 0 40 40" fill="none" xmlns="http://www.w3.org/2000/svg">
                <defs>
                  <linearGradient id="ds-grad" x1="0" y1="0" x2="40" y2="40" gradientUnits="userSpaceOnUse">
                    <stop offset="0%" stop-color="#4F46E5" />
                    <stop offset="100%" stop-color="#7C3AED" />
                  </linearGradient>
                </defs>
                <circle cx="20" cy="20" r="20" fill="url(#ds-grad)" />
                <path d="M12 20.5L17.5 26L28 15" stroke="white" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"/>
              </svg>
            </div>
            <div class="chat-header-info">
              <h2 class="chat-header-title">AI 电影助手</h2>
              <p class="chat-header-subtitle">
                <span class="status-dot"></span>
                Powered by DeepSeek
              </p>
            </div>
          </div>
          <div class="chat-header-right">
            <el-button text circle @click="clearChat" :disabled="messages.length === 0">
              <el-icon :size="18"><Delete /></el-icon>
            </el-button>
          </div>
        </header>

        <!-- Messages Area -->
        <div class="messages-area" ref="messagesContainerRef" @scroll="onScroll">
          <!-- Welcome / Empty State -->
          <div v-if="messages.length === 0" class="welcome-state">
            <div class="welcome-icon">
              <svg viewBox="0 0 80 80" fill="none" xmlns="http://www.w3.org/2000/svg">
                <defs>
                  <linearGradient id="wel-grad" x1="0" y1="0" x2="80" y2="80" gradientUnits="userSpaceOnUse">
                    <stop offset="0%" stop-color="#4F46E5" />
                    <stop offset="100%" stop-color="#7C3AED" />
                  </linearGradient>
                </defs>
                <circle cx="40" cy="40" r="38" stroke="url(#wel-grad)" stroke-width="2" fill="none" opacity="0.3"/>
                <circle cx="40" cy="40" r="38" stroke="url(#wel-grad)" stroke-width="1" fill="none" opacity="0.1" transform="scale(0.85) translate(7,7)"/>
                <path d="M24 41L35 52L56 30" stroke="url(#wel-grad)" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/>
              </svg>
            </div>
            <h3 class="welcome-title">你好，我是你的 AI 电影助手</h3>
            <p class="welcome-desc">
              我可以根据你的喜好推荐电影，帮你发现值得一看的影片。<br />
              试试下面的问题，或者直接告诉我你想看什么类型的电影。
            </p>
          </div>

          <!-- Chat Messages -->
          <TransitionGroup name="msg-list" tag="div" class="messages-list">
            <div
              v-for="msg in messages"
              :key="msg.id"
              class="message-row"
              :class="msg.role === 'user' ? 'message-user' : 'message-ai'"
            >
              <!-- AI Avatar -->
              <div v-if="msg.role === 'assistant'" class="message-avatar">
                <div class="ai-avatar-circle">
                  <svg viewBox="0 0 32 32" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <defs>
                      <linearGradient id="av-grad" x1="0" y1="0" x2="32" y2="32" gradientUnits="userSpaceOnUse">
                        <stop offset="0%" stop-color="#4F46E5" />
                        <stop offset="100%" stop-color="#7C3AED" />
                      </linearGradient>
                    </defs>
                    <circle cx="16" cy="16" r="16" fill="url(#av-grad)" />
                    <path d="M9.6 16.4L14 20.8L22.4 12" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                  </svg>
                </div>
              </div>

              <!-- Message Bubble -->
              <div class="message-body">
                <div class="message-bubble" :class="{ 'bubble-typing': msg.isTyping }">
                  <!-- Text Content with Markdown -->
                  <div
                    class="message-content"
                    v-html="renderMarkdown(msg.displayContent || msg.content)"
                  ></div>

                  <!-- Typing Cursor -->
                  <span v-if="msg.isTyping" class="typing-cursor">|</span>

                  <!-- Movie Cards Embedded in AI Response -->
                  <div v-if="msg.movies && msg.movies.length > 0 && !msg.isTyping" class="embedded-movies">
                    <div
                      v-for="movie in msg.movies"
                      :key="movie.id"
                      class="embedded-movie-card"
                      @click="goToMovie(movie.id)"
                    >
                      <el-image
                        :src="movie.coverUrl"
                        fit="cover"
                        class="embedded-poster"
                        lazy
                      >
                        <template #error>
                          <div class="embedded-poster-placeholder">
                            <el-icon :size="20"><Film /></el-icon>
                          </div>
                        </template>
                      </el-image>
                      <div class="embedded-info">
                        <span class="embedded-title">{{ movie.title }}</span>
                        <span class="embedded-rating">
                          <el-icon><StarFilled /></el-icon>
                          {{ movie.avgRating?.toFixed(1) || '-' }}
                        </span>
                        <span class="embedded-genre" v-if="movie.genre?.[0]">{{ movie.genre[0] }}</span>
                      </div>
                    </div>
                  </div>
                </div>
                <!-- Timestamp -->
                <div class="message-time">{{ formatTime(msg.timestamp) }}</div>
              </div>

              <!-- User Avatar (placeholder) -->
              <div v-if="msg.role === 'user'" class="message-avatar user-avatar-circle">
                <el-icon :size="16"><User /></el-icon>
              </div>
            </div>
          </TransitionGroup>

          <!-- Loading Indicator -->
          <div v-if="isLoading" class="loading-row">
            <div class="message-avatar">
              <div class="ai-avatar-circle">
                <svg viewBox="0 0 32 32" fill="none" xmlns="http://www.w3.org/2000/svg">
                  <defs>
                    <linearGradient id="av-grad2" x1="0" y1="0" x2="32" y2="32" gradientUnits="userSpaceOnUse">
                      <stop offset="0%" stop-color="#4F46E5" />
                      <stop offset="100%" stop-color="#7C3AED" />
                    </linearGradient>
                  </defs>
                  <circle cx="16" cy="16" r="16" fill="url(#av-grad2)" />
                  <path d="M9.6 16.4L14 20.8L22.4 12" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                </svg>
              </div>
            </div>
            <div class="message-body">
              <div class="thinking-bubble">
                <span class="thinking-dot"></span>
                <span class="thinking-dot"></span>
                <span class="thinking-dot"></span>
              </div>
            </div>
          </div>
        </div>

        <!-- Quick Suggestion Chips -->
        <div class="quick-chips" v-if="messages.length === 0">
          <span class="chips-label">试试这些：</span>
          <div class="chips-row">
            <el-button
              v-for="suggestion in quickSuggestions"
              :key="suggestion"
              size="default"
              round
              class="suggestion-chip"
              @click="sendQuick(suggestion)"
            >
              {{ suggestion }}
            </el-button>
          </div>
        </div>

        <!-- Input Area -->
        <div class="input-area">
          <div class="input-wrapper">
            <el-input
              v-model="inputText"
              type="textarea"
              :rows="1"
              :autosize="{ minRows: 1, maxRows: 4 }"
              placeholder="输入你想看的电影类型或问题..."
              class="chat-input"
              :disabled="isLoading"
              @keydown.enter.exact.prevent="sendMessage"
              @keydown="handleKeydown"
              resize="none"
            />
            <el-button
              type="primary"
              :icon="Promotion"
              circle
              size="large"
              class="send-btn"
              :disabled="!inputText.trim() || isLoading"
              :loading="isLoading"
              @click="sendMessage"
            />
          </div>
          <p class="input-hint">
            <el-icon :size="14"><InfoFilled /></el-icon>
            AI 生成内容仅供参考，具体排片以影院为准
          </p>
        </div>
      </main>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, nextTick, watch } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  TrendCharts,
  Film,
  VideoPlay,
  StarFilled,
  Star,
  Delete,
  User,
  Promotion,
  InfoFilled
} from '@element-plus/icons-vue'
import { aiApi, type ChatResponse } from '@/api/ai'
import { interactionApi } from '@/api/interaction'
import { useUserStore } from '@/stores/user'
import type { Movie } from '@/api/movie'

// ---- Types ----
interface Message {
  id: string
  role: 'user' | 'assistant'
  content: string
  displayContent: string
  movies?: Movie[]
  isTyping: boolean
  timestamp: number
}

// ---- Router & Stores ----
const router = useRouter()
const userStore = useUserStore()

// ---- State ----
const messages = ref<Message[]>([])
const inputText = ref('')
const isLoading = ref(false)
const popularMovies = ref<Movie[]>([])
const popularLoading = ref(true)
const messagesContainerRef = ref<HTMLElement | null>(null)
const wantStatuses = ref<Record<number, boolean>>({})
const wantLoading = ref<Record<number, boolean>>({})
const isNearBottom = ref(true)

// ---- Quick Suggestions ----
const quickSuggestions = [
  '最近有什么好看的科幻片？',
  '推荐类似流浪地球的电影',
  '适合约会的电影',
  '评分最高的动画片'
]

// ---- Helpers ----
let msgIdCounter = 0
function nextMsgId(): string {
  return `msg-${Date.now()}-${++msgIdCounter}`
}

function formatTime(ts: number): string {
  const d = new Date(ts)
  const h = d.getHours().toString().padStart(2, '0')
  const m = d.getMinutes().toString().padStart(2, '0')
  return `${h}:${m}`
}

function scrollToBottom(smooth = true) {
  nextTick(() => {
    const el = messagesContainerRef.value
    if (!el) return
    el.scrollTo({
      top: el.scrollHeight,
      behavior: smooth ? 'smooth' : 'instant'
    })
  })
}

function onScroll() {
  const el = messagesContainerRef.value
  if (!el) return
  const threshold = 80
  isNearBottom.value = el.scrollHeight - el.scrollTop - el.clientHeight < threshold
}

/**
 * Simple markdown to HTML renderer.
 * Supports: **bold**, *italic*, unordered lists, line breaks, numbered lists.
 */
function renderMarkdown(text: string): string {
  if (!text) return ''

  let html = text
    // Escape HTML entities first
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')

  // Bold: **text** or __text__
  html = html.replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>')
  html = html.replace(/__(.+?)__/g, '<strong>$1</strong>')

  // Italic: *text* or _text_ (but not inside words)
  html = html.replace(/(?<!\w)\*(.+?)\*(?!\w)/g, '<em>$1</em>')
  html = html.replace(/(?<!\w)_(.+?)_(?!\w)/g, '<em>$1</em>')

  // Inline code: `text`
  html = html.replace(/`(.+?)`/g, '<code class="inline-code">$1</code>')

  // Horizontal rule
  html = html.replace(/^---$|^\*\*\*$|^___$/gm, '<hr class="md-hr">')

  // Split into lines for block-level processing
  const lines = html.split('\n')
  const result: string[] = []
  let inList = false
  let listType: 'ul' | 'ol' | null = null

  function closeList() {
    if (inList && listType) {
      result.push(listType === 'ul' ? '</ul>' : '</ol>')
      inList = false
      listType = null
    }
  }

  for (const line of lines) {
    // Ordered list item
    const olMatch = line.match(/^(\d+)\.\s+(.+)$/)
    if (olMatch) {
      if (!inList || listType !== 'ol') {
        closeList()
        result.push('<ol class="md-list">')
        inList = true
        listType = 'ol'
      }
      result.push(`<li>${olMatch[2]}</li>`)
      continue
    }

    // Unordered list item
    const ulMatch = line.match(/^[\-\*]\s+(.+)$/)
    if (ulMatch) {
      if (!inList || listType !== 'ul') {
        closeList()
        result.push('<ul class="md-list">')
        inList = true
        listType = 'ul'
      }
      result.push(`<li>${ulMatch[1]}</li>`)
      continue
    }

    // Not a list item — close any open list
    closeList()

    // Heading-like patterns (### text)
    const h3Match = line.match(/^###\s+(.+)$/)
    if (h3Match) {
      result.push(`<h3 class="md-h3">${h3Match[1]}</h3>`)
      continue
    }
    const h2Match = line.match(/^##\s+(.+)$/)
    if (h2Match) {
      result.push(`<h2 class="md-h2">${h2Match[1]}</h2>`)
      continue
    }

    // Empty line
    if (line.trim() === '') {
      result.push('<br>')
      continue
    }

    result.push(line)
  }

  // Close any remaining list
  closeList()

  return result.join('\n')
}

// ---- Typing Animation ----
function animateTyping(msg: Message) {
  const fullText = msg.content
  let i = 0
  msg.isTyping = true
  msg.displayContent = ''

  const interval = setInterval(() => {
    if (i < fullText.length) {
      // Variable speed: faster for longer texts, slow down near the end
      const remaining = fullText.length - i
      const chunk = Math.max(1, Math.ceil(remaining / 12))
      i += chunk
      if (i > fullText.length) i = fullText.length
      msg.displayContent = fullText.slice(0, i)
      if (isNearBottom.value) scrollToBottom(false)
    } else {
      clearInterval(interval)
      msg.isTyping = false
      msg.displayContent = fullText
    }
  }, 22)
}

// ---- API Calls ----
async function loadPopular() {
  popularLoading.value = true
  try {
    const data = await aiApi.getPopular()
    popularMovies.value = data || []
  } catch {
    // Silently fail - popular section is optional
    popularMovies.value = []
  } finally {
    popularLoading.value = false
  }
}

async function sendMessage() {
  const text = inputText.value.trim()
  if (!text || isLoading.value) return

  // Add user message
  const userMsg: Message = {
    id: nextMsgId(),
    role: 'user',
    content: text,
    displayContent: text,
    isTyping: false,
    timestamp: Date.now()
  }
  messages.value.push(userMsg)
  inputText.value = ''
  isLoading.value = true

  scrollToBottom()

  try {
    const res: ChatResponse = await aiApi.chat(text)

    // Add AI message
    const aiMsg: Message = {
      id: nextMsgId(),
      role: 'assistant',
      content: res.reply || '抱歉，我暂时无法回答这个问题。',
      displayContent: '',
      movies: res.movies,
      isTyping: true,
      timestamp: Date.now()
    }
    messages.value.push(aiMsg)

    scrollToBottom()

    // Start typing animation
    animateTyping(aiMsg)
  } catch {
    // Add error message
    const errMsg: Message = {
      id: nextMsgId(),
      role: 'assistant',
      content: '抱歉，服务暂时不可用，请稍后再试。',
      displayContent: '抱歉，服务暂时不可用，请稍后再试。',
      isTyping: false,
      timestamp: Date.now()
    }
    messages.value.push(errMsg)
    ElMessage.error('消息发送失败，请稍后再试')
  } finally {
    isLoading.value = false
    scrollToBottom()
  }
}

function sendQuick(suggestion: string) {
  inputText.value = suggestion
  sendMessage()
}

function clearChat() {
  messages.value = []
}

function goToMovie(id: number) {
  router.push(`/movies/${id}`)
}

async function toggleWant(movie: Movie) {
  if (!userStore.isLoggedIn) {
    ElMessage.warning('请先登录')
    return
  }

  const movieId = movie.id
  if (wantLoading.value[movieId]) return

  wantLoading.value[movieId] = true
  try {
    if (wantStatuses.value[movieId]) {
      // TODO: Remove want - need action ID. For now just toggle locally.
      wantStatuses.value[movieId] = false
      if (movie.wantCount !== undefined) movie.wantCount = Math.max(0, (movie.wantCount || 1) - 1)
    } else {
      await interactionApi.addAction({
        targetType: 'MOVIE',
        targetId: movieId,
        actionType: 'WANT_TO_SEE'
      })
      wantStatuses.value[movieId] = true
      if (movie.wantCount !== undefined) movie.wantCount = (movie.wantCount || 0) + 1
      ElMessage.success('已标记为想看')
    }
  } catch {
    // Revert on error
  } finally {
    wantLoading.value[movieId] = false
  }
}

function handleKeydown(e: KeyboardEvent) {
  // Shift+Enter for newline, Enter alone sends
  if (e.key === 'Enter' && !e.shiftKey) {
    // Handled by @keydown.enter.exact.prevent on the input
  }
}

// ---- Lifecycle ----
onMounted(() => {
  loadPopular()
})

// Auto-scroll when new messages are added (external changes)
watch(
  () => messages.value.length,
  () => {
    if (isNearBottom.value) {
      scrollToBottom()
    }
  }
)
</script>

<style lang="scss" scoped>
// ==================== Color Tokens ====================
$ai-primary: #4F46E5;
$ai-primary-light: #6366F1;
$ai-secondary: #7C3AED;
$ai-gradient: linear-gradient(135deg, $ai-primary 0%, $ai-secondary 100%);
$bg-page: #f0f2f5;
$bg-left: #ffffff;
$bg-chat: #f8f9fc;
$text-primary: #1f2937;
$text-secondary: #6b7280;
$text-muted: #9ca3af;
$border-color: #e5e7eb;
$shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);
$shadow-md: 0 4px 12px rgba(0, 0, 0, 0.08);
$shadow-lg: 0 8px 30px rgba(0, 0, 0, 0.12);
$radius-sm: 8px;
$radius-md: 12px;
$radius-lg: 18px;
$radius-xl: 24px;

// ==================== Page Layout ====================
.ai-chat-page {
  height: calc(100vh - 60px);
  background: $bg-page;
}

.ai-chat-layout {
  display: flex;
  height: 100%;
  max-width: 1500px;
  margin: 0 auto;
  overflow: hidden;
}

// ==================== Left Panel ====================
.popular-panel {
  width: 30%;
  min-width: 340px;
  max-width: 420px;
  background: $bg-left;
  border-right: 1px solid $border-color;
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

.popular-header {
  padding: 20px 20px 16px;
  display: flex;
  align-items: center;
  gap: 12px;
  border-bottom: 1px solid $border-color;
  flex-shrink: 0;
}

.popular-header-icon {
  width: 42px;
  height: 42px;
  border-radius: $radius-md;
  background: $ai-gradient;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  flex-shrink: 0;
}

.popular-header-text {
  .popular-title {
    font-size: 18px;
    font-weight: 700;
    color: $text-primary;
    margin: 0;
    line-height: 1.3;
  }
  .popular-subtitle {
    font-size: 12px;
    color: $text-muted;
    margin: 2px 0 0;
  }
}

.popular-list {
  flex: 1;
  overflow-y: auto;
  padding: 12px 16px;
  display: flex;
  flex-direction: column;
  gap: 12px;

  &::-webkit-scrollbar {
    width: 4px;
  }
  &::-webkit-scrollbar-thumb {
    background: #d1d5db;
    border-radius: 4px;
  }
}

// Movie Card
.movie-card {
  display: flex;
  gap: 12px;
  padding: 10px;
  border-radius: $radius-md;
  cursor: pointer;
  transition: all 0.25s ease;
  background: #fff;
  border: 1px solid transparent;

  &:hover {
    background: #f9fafb;
    border-color: $border-color;
    box-shadow: $shadow-md;
    transform: translateY(-1px);

    .poster-overlay {
      opacity: 1;
    }
  }
}

.movie-card-poster {
  position: relative;
  width: 72px;
  height: 100px;
  border-radius: $radius-sm;
  overflow: hidden;
  flex-shrink: 0;

  .poster-img {
    width: 100%;
    height: 100%;
    :deep(img) {
      border-radius: $radius-sm;
    }
  }
}

.poster-placeholder {
  width: 100%;
  height: 100%;
  background: linear-gradient(135deg, #e5e7eb, #d1d5db);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #9ca3af;
}

.poster-overlay {
  position: absolute;
  inset: 0;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  opacity: 0;
  transition: opacity 0.25s ease;
}

.movie-card-info {
  flex: 1;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  min-width: 0;
}

.movie-card-title {
  font-size: 14px;
  font-weight: 600;
  color: $text-primary;
  margin: 0;
  line-height: 1.3;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.movie-card-meta {
  display: flex;
  align-items: center;
  gap: 8px;
}

.movie-rating {
  display: flex;
  align-items: center;
  gap: 3px;
  color: #f59e0b;
  font-size: 13px;
  font-weight: 600;

  .rating-star {
    font-size: 13px;
  }
}

.movie-genre {
  font-size: 11px;
  color: $text-muted;
  background: #f3f4f6;
  padding: 1px 8px;
  border-radius: 10px;
}

.movie-card-actions {
  .want-btn {
    font-size: 12px;
    height: 26px;
    padding: 0 12px;
    transition: all 0.2s ease;

    .want-count {
      margin-left: 2px;
      font-size: 11px;
      opacity: 0.7;
    }
  }
}

// Card list transitions
.card-list-enter-active {
  transition: all 0.4s ease-out;
}
.card-list-leave-active {
  transition: all 0.3s ease-in;
}
.card-list-enter-from {
  opacity: 0;
  transform: translateY(20px);
}

// ==================== Right Panel: Chat ====================
.chat-panel {
  flex: 1;
  display: flex;
  flex-direction: column;
  background: $bg-chat;
  min-width: 0;
  position: relative;
}

// Chat Header
.chat-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 14px 24px;
  background: #fff;
  border-bottom: 1px solid $border-color;
  flex-shrink: 0;
}

.chat-header-left {
  display: flex;
  align-items: center;
  gap: 12px;
}

.ai-logo {
  width: 40px;
  height: 40px;
  flex-shrink: 0;

  .deepseek-svg {
    width: 100%;
    height: 100%;
  }
}

.chat-header-info {
  .chat-header-title {
    font-size: 17px;
    font-weight: 700;
    color: $text-primary;
    margin: 0;
    line-height: 1.3;
  }
  .chat-header-subtitle {
    font-size: 12px;
    color: $text-muted;
    margin: 2px 0 0;
    display: flex;
    align-items: center;
    gap: 6px;
  }
}

.status-dot {
  width: 7px;
  height: 7px;
  border-radius: 50%;
  background: #10b981;
  display: inline-block;
  box-shadow: 0 0 0 2px rgba(16, 185, 129, 0.2);
  animation: pulse-dot 2s ease-in-out infinite;
}

@keyframes pulse-dot {
  0%, 100% { box-shadow: 0 0 0 2px rgba(16, 185, 129, 0.2); }
  50% { box-shadow: 0 0 0 6px rgba(16, 185, 129, 0.1); }
}

// ==================== Messages Area ====================
.messages-area {
  flex: 1;
  overflow-y: auto;
  padding: 20px 24px;
  display: flex;
  flex-direction: column;
  gap: 4px;

  &::-webkit-scrollbar {
    width: 5px;
  }
  &::-webkit-scrollbar-thumb {
    background: #d1d5db;
    border-radius: 5px;
  }
}

// Welcome State
.welcome-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  flex: 1;
  padding: 40px 20px;
  text-align: center;
}

.welcome-icon {
  width: 80px;
  height: 80px;
  margin-bottom: 20px;
  animation: float 3s ease-in-out infinite;

  svg {
    width: 100%;
    height: 100%;
  }
}

@keyframes float {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-8px); }
}

.welcome-title {
  font-size: 22px;
  font-weight: 700;
  color: $text-primary;
  margin: 0 0 10px;
}

.welcome-desc {
  font-size: 14px;
  color: $text-secondary;
  line-height: 1.7;
  max-width: 460px;
  margin: 0;
}

// Messages List
.messages-list {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

// Message Row
.message-row {
  display: flex;
  gap: 10px;
  max-width: 85%;
  animation: msg-in 0.35s ease-out;

  &.message-user {
    align-self: flex-end;
    flex-direction: row-reverse;

    .message-body {
      align-items: flex-end;
    }

    .message-bubble {
      background: $ai-gradient;
      color: #fff;
      border-radius: $radius-lg $radius-lg 4px $radius-lg;

      :deep(strong) {
        color: #fff;
      }

      :deep(a) {
        color: #e0e7ff;
      }
    }

    .message-time {
      text-align: right;
      padding-right: 8px;
    }
  }

  &.message-ai {
    align-self: flex-start;

    .message-bubble {
      background: #fff;
      color: $text-primary;
      border-radius: $radius-lg $radius-lg $radius-lg 4px;
      box-shadow: $shadow-sm;
      border: 1px solid $border-color;
    }
  }
}

@keyframes msg-in {
  from {
    opacity: 0;
    transform: translateY(12px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.message-avatar {
  flex-shrink: 0;
  margin-top: 4px;
}

.ai-avatar-circle {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  overflow: hidden;

  svg {
    width: 100%;
    height: 100%;
  }
}

.user-avatar-circle {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  background: linear-gradient(135deg, #60a5fa, #3b82f6);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
}

.message-body {
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.message-bubble {
  padding: 12px 16px;
  font-size: 14px;
  line-height: 1.65;
  word-break: break-word;
  transition: all 0.2s ease;
  position: relative;

  &.bubble-typing {
    min-width: 60px;
  }
}

.message-content {
  :deep(strong) {
    font-weight: 700;
    color: $ai-primary;
  }

  :deep(em) {
    font-style: italic;
    color: $text-secondary;
  }

  :deep(.inline-code) {
    background: rgba(127, 127, 127, 0.1);
    padding: 1px 6px;
    border-radius: 4px;
    font-size: 0.9em;
    font-family: 'SF Mono', 'Fira Code', monospace;
  }

  :deep(.md-h3) {
    font-size: 15px;
    font-weight: 700;
    margin: 8px 0 4px;
    color: $text-primary;
  }

  :deep(.md-h2) {
    font-size: 16px;
    font-weight: 700;
    margin: 10px 0 4px;
    color: $text-primary;
  }

  :deep(.md-list) {
    margin: 4px 0;
    padding-left: 18px;
  }

  :deep(.md-list li) {
    margin-bottom: 2px;
    line-height: 1.6;
  }

  :deep(.md-hr) {
    border: none;
    border-top: 1px solid $border-color;
    margin: 10px 0;
  }

  :deep(a) {
    color: $ai-primary;
    text-decoration: underline;
  }
}

.typing-cursor {
  display: inline-block;
  font-weight: 400;
  color: $ai-primary;
  animation: blink 0.8s step-end infinite;
  margin-left: 1px;
}

@keyframes blink {
  0%, 100% { opacity: 1; }
  50% { opacity: 0; }
}

.message-time {
  font-size: 11px;
  color: $text-muted;
  padding-left: 8px;
  user-select: none;
}

// Embedded Movie Cards
.embedded-movies {
  margin-top: 12px;
  padding-top: 10px;
  border-top: 1px solid rgba(127, 127, 127, 0.15);
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.embedded-movie-card {
  display: flex;
  gap: 8px;
  padding: 6px;
  border-radius: $radius-sm;
  background: rgba(127, 127, 127, 0.05);
  cursor: pointer;
  transition: all 0.2s ease;
  max-width: 220px;

  &:hover {
    background: rgba(127, 127, 127, 0.12);
    transform: translateY(-1px);
  }
}

.embedded-poster {
  width: 40px;
  height: 56px;
  border-radius: 4px;
  overflow: hidden;
  flex-shrink: 0;
}

.embedded-poster-placeholder {
  width: 40px;
  height: 56px;
  background: #e5e7eb;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #9ca3af;
  border-radius: 4px;
}

.embedded-info {
  display: flex;
  flex-direction: column;
  justify-content: center;
  gap: 2px;
  min-width: 0;
}

.embedded-title {
  font-size: 13px;
  font-weight: 600;
  color: $text-primary;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.embedded-rating {
  font-size: 11px;
  color: #f59e0b;
  display: flex;
  align-items: center;
  gap: 2px;
}

.embedded-genre {
  font-size: 10px;
  color: $text-muted;
}

// Thinking / Loading Bubble
.loading-row {
  display: flex;
  gap: 10px;
  align-items: flex-start;
  animation: msg-in 0.3s ease-out;
}

.thinking-bubble {
  display: flex;
  gap: 5px;
  padding: 14px 18px;
  background: #fff;
  border-radius: $radius-lg $radius-lg $radius-lg 4px;
  border: 1px solid $border-color;
  box-shadow: $shadow-sm;
}

.thinking-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: $ai-primary;
  opacity: 0.4;
  animation: thinking-bounce 1.2s ease-in-out infinite;

  &:nth-child(2) {
    animation-delay: 0.15s;
  }
  &:nth-child(3) {
    animation-delay: 0.3s;
  }
}

@keyframes thinking-bounce {
  0%, 60%, 100% {
    opacity: 0.4;
    transform: scale(0.8);
  }
  30% {
    opacity: 1;
    transform: scale(1.15);
  }
}

// Message list transitions
.msg-list-enter-active {
  transition: all 0.35s ease-out;
}
.msg-list-leave-active {
  transition: all 0.2s ease-in;
}
.msg-list-enter-from {
  opacity: 0;
  transform: translateY(14px);
}
.msg-list-leave-to {
  opacity: 0;
  transform: translateX(-10px);
}

// ==================== Quick Chips ====================
.quick-chips {
  padding: 10px 24px 4px;
  flex-shrink: 0;
  display: flex;
  align-items: center;
  gap: 8px;
  flex-wrap: wrap;
}

.chips-label {
  font-size: 12px;
  color: $text-muted;
  white-space: nowrap;
}

.chips-row {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.suggestion-chip {
  font-size: 13px;
  padding: 6px 16px;
  border-radius: 20px;
  background: #fff;
  border: 1px solid $border-color;
  color: $text-secondary;
  transition: all 0.2s ease;
  white-space: nowrap;

  &:hover {
    color: $ai-primary;
    border-color: $ai-primary-light;
    background: rgba($ai-primary, 0.04);
    transform: translateY(-1px);
    box-shadow: 0 2px 8px rgba($ai-primary, 0.12);
  }

  &:active {
    transform: scale(0.97);
  }
}

// ==================== Input Area ====================
.input-area {
  padding: 12px 24px 14px;
  background: #fff;
  border-top: 1px solid $border-color;
  flex-shrink: 0;
}

.input-wrapper {
  display: flex;
  gap: 10px;
  align-items: flex-end;
}

.chat-input {
  flex: 1;

  :deep(.el-textarea__inner) {
    border-radius: $radius-xl;
    padding: 10px 18px;
    font-size: 14px;
    line-height: 1.5;
    background: #f3f4f6;
    border: 1px solid transparent;
    resize: none;
    transition: all 0.2s ease;

    &:focus {
      background: #fff;
      border-color: $ai-primary-light;
      box-shadow: 0 0 0 3px rgba($ai-primary, 0.08);
    }

    &::placeholder {
      color: $text-muted;
    }
  }
}

.send-btn {
  flex-shrink: 0;
  width: 42px;
  height: 42px;
  background: $ai-gradient !important;
  border: none !important;
  transition: all 0.2s ease;

  &:hover:not(:disabled) {
    transform: scale(1.06);
    box-shadow: 0 4px 16px rgba($ai-primary, 0.35);
  }

  &:active:not(:disabled) {
    transform: scale(0.95);
  }

  &:disabled {
    background: #e5e7eb !important;
    color: #9ca3af !important;
  }
}

.input-hint {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 11px;
  color: $text-muted;
  margin: 8px 0 0 6px;
}

// ==================== Responsive ====================
@media (max-width: 900px) {
  .ai-chat-layout {
    flex-direction: column;
  }

  .popular-panel {
    width: 100%;
    max-width: 100%;
    min-width: 0;
    max-height: 40vh;
    border-right: none;
    border-bottom: 1px solid $border-color;
  }

  .chat-panel {
    min-height: 0;
  }

  .message-row {
    max-width: 92%;
  }

  .quick-chips {
    padding: 8px 16px 2px;
  }

  .input-area {
    padding: 10px 16px 12px;
  }
}
</style>

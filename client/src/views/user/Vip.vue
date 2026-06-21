<template>
  <div class="vip-page">
    <div class="page-title">
      <h2>VIP 会员中心</h2>
      <p class="page-subtitle">升级会员享受更多特权</p>
    </div>

    <!-- Loading -->
    <el-skeleton v-if="loading" animated :rows="4" />

    <template v-else>
      <!-- Current VIP Card -->
      <div class="current-vip-card" :class="`vip-level-${vipInfo.level}`">
        <div class="vip-card-bg" />
        <div class="vip-card-content">
          <div class="vip-level-section">
            <div class="vip-level-icon">
              <el-icon :size="40"><Medal /></el-icon>
            </div>
            <div class="vip-level-info">
              <div class="vip-level-name">
                {{ vipInfo.isVip ? vipInfo.levelName : '普通用户' }}
              </div>
              <div v-if="vipInfo.isVip" class="vip-level-discount">
                享 {{ (vipInfo.discount * 10).toFixed(1) }} 折购票优惠
              </div>
              <div v-else class="vip-level-discount">
                升级VIP享受更多优惠
              </div>
            </div>
          </div>

          <div class="vip-stats">
            <div class="vip-stat-item">
              <div class="stat-value">{{ vipInfo.points }}</div>
              <div class="stat-label">当前积分</div>
            </div>
            <div class="vip-stat-divider" />
            <div class="vip-stat-item">
              <div class="stat-value">¥{{ vipInfo.totalSpent?.toFixed(0) || '0' }}</div>
              <div class="stat-label">累计消费</div>
            </div>
            <div class="vip-stat-divider" />
            <div class="vip-stat-item">
              <div class="stat-value">
                {{ vipInfo.expireTime ? formatDate(vipInfo.expireTime) : '-' }}
              </div>
              <div class="stat-label">{{ vipInfo.isVip ? '到期时间' : '未开通' }}</div>
            </div>
          </div>

          <!-- Action buttons -->
          <div class="vip-actions">
            <el-button
              v-if="!vipInfo.isVip"
              type="warning"
              size="large"
              round
              @click="handleUpgrade"
            >
              <el-icon><Top /></el-icon>
              立即升级
            </el-button>
            <el-button
              v-else
              type="warning"
              size="large"
              round
              @click="handleRenew"
            >
              <el-icon><RefreshRight /></el-icon>
              续费会员
            </el-button>
            <el-button
              v-if="vipInfo.isVip"
              size="large"
              round
              plain
              @click="handleUpgrade"
            >
              <el-icon><Top /></el-icon>
              升级更高等级
            </el-button>
          </div>
        </div>
      </div>

      <!-- Current Benefits -->
      <div class="benefits-section">
        <h3 class="section-title">当前权益</h3>
        <div class="benefits-grid">
          <div
            v-for="(benefit, idx) in vipInfo.benefits"
            :key="idx"
            class="benefit-item"
          >
            <el-icon :size="24" color="#67c23a"><CircleCheckFilled /></el-icon>
            <span>{{ benefit }}</span>
          </div>
          <el-empty
            v-if="vipInfo.benefits.length === 0"
            description="暂无权益信息"
            :image-size="60"
          />
        </div>
      </div>

      <!-- VIP Tiers Comparison Table -->
      <div class="tiers-section">
        <h3 class="section-title">VIP 等级对比</h3>
        <div v-if="tiers.length === 0" class="tiers-empty">
          <el-empty description="暂无等级信息" :image-size="80" />
        </div>
        <div v-else class="tiers-table-wrapper">
          <table class="tiers-table">
            <thead>
              <tr>
                <th>权益项</th>
                <th
                  v-for="tier in tiers"
                  :key="tier.level"
                  :style="{ color: tier.color }"
                >
                  <div class="tier-header-icon">
                    <el-icon :size="22"><Medal /></el-icon>
                  </div>
                  {{ tier.name }}
                </th>
              </tr>
            </thead>
            <tbody>
              <tr>
                <td>购票折扣</td>
                <td v-for="tier in tiers" :key="tier.level">
                  <span :style="{ color: tier.color, fontWeight: 600 }">
                    {{ (tier.discount * 10).toFixed(1) }} 折
                  </span>
                </td>
              </tr>
              <tr>
                <td>积分倍率</td>
                <td v-for="tier in tiers" :key="tier.level">
                  {{ tier.pointsMultiplier }}x
                </td>
              </tr>
              <tr>
                <td>月度优惠券</td>
                <td v-for="tier in tiers" :key="tier.level">
                  {{ tier.monthlyCoupons }} 张
                </td>
              </tr>
              <tr>
                <td>生日礼包</td>
                <td v-for="tier in tiers" :key="tier.level">
                  {{ tier.birthdayBonus }} 积分
                </td>
              </tr>
              <tr>
                <td>升级条件</td>
                <td v-for="tier in tiers" :key="tier.level">
                  {{ tier.upgradeCondition }}
                </td>
              </tr>
              <tr v-for="(benefit, bIdx) in allBenefits" :key="'b-' + bIdx">
                <td>{{ benefit.label }}</td>
                <td v-for="tier in tiers" :key="tier.level">
                  <el-icon
                    v-if="tier.benefits.includes(benefit.key)"
                    :size="18"
                    color="#67c23a"
                  >
                    <Check />
                  </el-icon>
                  <el-icon v-else :size="18" color="#c0c4cc">
                    <Close />
                  </el-icon>
                </td>
              </tr>
              <tr class="tier-action-row">
                <td></td>
                <td v-for="tier in tiers" :key="tier.level">
                  <el-tag
                    v-if="tier.level === vipInfo.level && vipInfo.isVip"
                    type="warning"
                    effect="dark"
                  >
                    当前等级
                  </el-tag>
                  <el-button
                    v-else-if="tier.level > vipInfo.level"
                    size="small"
                    :type="tier.level === 1 ? 'warning' : 'primary'"
                    plain
                    @click="handleUpgrade"
                  >
                    升级
                  </el-button>
                  <span v-else class="text-muted">-</span>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </template>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import {
  Medal,
  Top,
  RefreshRight,
  CircleCheckFilled,
  Check,
  Close
} from '@element-plus/icons-vue'
import { userApi, type VipInfo, type VipTier } from '@/api/user'

const loading = ref(false)
const vipInfo = ref<VipInfo>({
  isVip: false,
  level: 0,
  levelName: '普通用户',
  discount: 1,
  points: 0,
  totalSpent: 0,
  expireTime: '',
  benefits: []
})
const tiers = ref<VipTier[]>([])

// Generic benefit keys collected across all tiers
const allBenefits = computed(() => {
  const seen = new Map<string, string>()
  for (const tier of tiers.value) {
    for (const b of tier.benefits) {
      if (!seen.has(b)) {
        seen.set(b, b)
      }
    }
  }
  return Array.from(seen.values()).map((key) => ({
    key,
    label: key // The benefit string itself is the label
  }))
})

function formatDate(dateStr: string): string {
  if (!dateStr) return ''
  try {
    return new Date(dateStr).toLocaleDateString('zh-CN', {
      year: 'numeric',
      month: '2-digit',
      day: '2-digit'
    })
  } catch {
    return dateStr
  }
}

async function loadData() {
  loading.value = true
  try {
    const [vipRes, tiersRes] = await Promise.all([
      userApi.getVipInfo(),
      userApi.getVipTiers()
    ])
    vipInfo.value = vipRes
    tiers.value = tiersRes || []
  } catch {
    ElMessage.error('加载VIP信息失败')
  } finally {
    loading.value = false
  }
}

function handleUpgrade() {
  ElMessage.info('升级功能即将上线，敬请期待')
}

function handleRenew() {
  ElMessage.info('续费功能即将上线，敬请期待')
}

onMounted(() => {
  loadData()
})
</script>

<style lang="scss" scoped>
.vip-page {
  .page-title {
    margin-bottom: 24px;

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

// Current VIP Card
.current-vip-card {
  position: relative;
  border-radius: 14px;
  overflow: hidden;
  margin-bottom: 28px;
  min-height: 200px;

  &.vip-level-0 {
    background: linear-gradient(135deg, #1a1a2e, #16213e);
  }

  &.vip-level-1 {
    background: linear-gradient(135deg, #434343, #2c3e50);
  }

  &.vip-level-2 {
    background: linear-gradient(135deg, #0f3460, #1a1a2e);
  }

  &.vip-level-3 {
    background: linear-gradient(135deg, #2d1b69, #1a1a2e);
  }

  &.vip-level-4 {
    background: linear-gradient(135deg, #f5a623, #e6a23c);
  }

  .vip-card-bg {
    position: absolute;
    inset: 0;
    background: radial-gradient(
      circle at 80% 20%,
      rgba(255, 255, 255, 0.05) 0%,
      transparent 60%
    );
    pointer-events: none;
  }

  .vip-card-content {
    position: relative;
    z-index: 1;
    padding: 28px 32px;
    color: #fff;
  }
}

.vip-level-section {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 24px;

  .vip-level-icon {
    width: 64px;
    height: 64px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: rgba(255, 255, 255, 0.15);
    border-radius: 50%;
    flex-shrink: 0;
  }

  .vip-level-info {
    .vip-level-name {
      font-size: 24px;
      font-weight: 700;
    }

    .vip-level-discount {
      font-size: 14px;
      opacity: 0.8;
      margin-top: 4px;
    }
  }
}

.vip-stats {
  display: flex;
  align-items: center;
  background: rgba(255, 255, 255, 0.1);
  border-radius: 10px;
  padding: 16px 20px;
  margin-bottom: 20px;

  .vip-stat-item {
    flex: 1;
    text-align: center;

    .stat-value {
      font-size: 18px;
      font-weight: 700;
    }

    .stat-label {
      font-size: 12px;
      opacity: 0.7;
      margin-top: 4px;
    }
  }

  .vip-stat-divider {
    width: 1px;
    height: 32px;
    background: rgba(255, 255, 255, 0.2);
    flex-shrink: 0;
  }
}

.vip-actions {
  display: flex;
  gap: 12px;
}

// Benefits Section
.benefits-section {
  margin-bottom: 28px;

  .section-title {
    font-size: 18px;
    font-weight: 600;
    color: #303133;
    margin: 0 0 16px;
  }
}

.benefits-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
  gap: 12px;
}

.benefit-item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 12px 16px;
  background: #f0f9eb;
  border-radius: 8px;
  font-size: 14px;
  color: #303133;
}

// Tiers Section
.tiers-section {
  .section-title {
    font-size: 18px;
    font-weight: 600;
    color: #303133;
    margin: 0 0 16px;
  }
}

.tiers-empty {
  padding: 20px 0;
}

.tiers-table-wrapper {
  overflow-x: auto;
}

.tiers-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 14px;

  th,
  td {
    padding: 12px 16px;
    text-align: center;
    border-bottom: 1px solid #ebeef5;
  }

  thead th {
    background: #f5f7fa;
    font-weight: 700;
    color: #303133;
    white-space: nowrap;

    &:first-child {
      text-align: left;
      color: #606266;
      font-weight: 600;
    }

    .tier-header-icon {
      margin-bottom: 4px;
    }
  }

  tbody td {
    color: #606266;

    &:first-child {
      text-align: left;
      font-weight: 500;
      color: #303133;
      white-space: nowrap;
    }
  }

  .tier-action-row td {
    padding: 16px;
    border-bottom: none;
  }

  .text-muted {
    color: #c0c4cc;
  }
}
</style>

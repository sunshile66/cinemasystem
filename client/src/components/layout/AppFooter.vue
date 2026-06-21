<template>
  <div class="footer-wrapper">
    <div class="footer-inner">
      <div class="footer-top">
        <div class="footer-section">
          <h4 class="footer-title">CineVault</h4>
          <p class="footer-desc">
            CineVault 是领先的在线电影票务平台，为您提供便捷的选座购票体验，
            覆盖全国数千家影院，让观影更简单。
          </p>
          <div class="footer-social">
            <el-icon :size="22"><ChatDotRound /></el-icon>
            <el-icon :size="22"><Share /></el-icon>
            <el-icon :size="22"><HelpFilled /></el-icon>
          </div>
        </div>

        <div class="footer-section">
          <h4 class="footer-title">快速链接</h4>
          <ul class="footer-links">
            <li><router-link to="/movies">正在热映</router-link></li>
            <li><router-link to="/movies?status=coming-soon">即将上映</router-link></li>
            <li><router-link to="/cinemas">附近影院</router-link></li>
            <li><router-link to="/movies">排行榜</router-link></li>
          </ul>
        </div>

        <div class="footer-section">
          <h4 class="footer-title">帮助中心</h4>
          <ul class="footer-links">
            <li><a href="#">购票流程</a></li>
            <li><a href="#">退改签规则</a></li>
            <li><a href="#">常见问题</a></li>
            <li><a href="#">联系我们</a></li>
          </ul>
        </div>

        <div class="footer-section">
          <h4 class="footer-title">关于我们</h4>
          <ul class="footer-links">
            <li><a href="#">公司介绍</a></li>
            <li><a href="#">加入我们</a></li>
            <li><a href="#">商务合作</a></li>
            <li><a href="#">用户协议</a></li>
            <li><a href="#">隐私政策</a></li>
          </ul>
        </div>

        <div class="footer-section">
          <h4 class="footer-title">联系我们</h4>
          <div class="footer-contact">
            <p><el-icon><Phone /></el-icon> 400-888-9999</p>
            <p><el-icon><Message /></el-icon> support@cinevault.cn</p>
            <p><el-icon><Clock /></el-icon> 周一至周日 9:00-21:00</p>
          </div>
        </div>
      </div>

      <div class="footer-bottom">
        <p>&copy; {{ currentYear }} CineVault 在线电影票务系统. 保留所有权利.</p>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import {
  ChatDotRound,
  Share,
  HelpFilled,
  Phone,
  Message,
  Clock
} from '@element-plus/icons-vue'

const currentYear = computed(() => new Date().getFullYear())
</script>

<style lang="scss" scoped>
.footer-wrapper {
  background: #2c3e50;
  color: #c0c4cc;
  margin-top: 60px;
}

.footer-inner {
  max-width: 1400px;
  margin: 0 auto;
  padding: 48px 20px 24px;
}

.footer-top {
  display: grid;
  grid-template-columns: 2fr 1fr 1fr 1fr 1fr;
  gap: 32px;
  padding-bottom: 32px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
}

.footer-section {
  .footer-title {
    font-size: 16px;
    font-weight: 600;
    color: #fff;
    margin: 0 0 16px;
  }

  .footer-desc {
    font-size: 13px;
    line-height: 1.8;
    margin: 0 0 16px;
  }

  .footer-social {
    display: flex;
    gap: 12px;

    .el-icon {
      cursor: pointer;
      color: #c0c4cc;
      transition: color 0.2s;

      &:hover {
        color: #409eff;
      }
    }
  }

  .footer-links {
    list-style: none;
    padding: 0;
    margin: 0;

    li {
      margin-bottom: 10px;

      a {
        color: #c0c4cc;
        text-decoration: none;
        font-size: 13px;
        transition: color 0.2s;

        &:hover {
          color: #409eff;
        }
      }
    }
  }

  .footer-contact {
    p {
      display: flex;
      align-items: center;
      gap: 8px;
      margin: 0 0 10px;
      font-size: 13px;
    }
  }
}

.footer-bottom {
  padding-top: 20px;
  text-align: center;
  font-size: 12px;
  color: #909399;

  p {
    margin: 0;
  }
}

@media (max-width: 900px) {
  .footer-top {
    grid-template-columns: 1fr 1fr;
  }
}

@media (max-width: 600px) {
  .footer-top {
    grid-template-columns: 1fr;
  }
}
</style>

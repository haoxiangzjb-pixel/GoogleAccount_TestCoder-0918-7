/**
 * 订单状态枚举
 */
export enum OrderStatus {
  PENDING = 'PENDING',        // 待处理
  CONFIRMED = 'CONFIRMED',    // 已确认
  SHIPPED = 'SHIPPED',        // 已发货
  DELIVERED = 'DELIVERED',    // 已送达
  CANCELLED = 'CANCELLED',    // 已取消
  REFUNDED = 'REFUNDED'       // 已退款
}

// 示例用法
console.log('订单状态枚举定义完成');
console.log('待处理状态:', OrderStatus.PENDING);
console.log('已发货状态:', OrderStatus.SHIPPED);
console.log('已取消状态:', OrderStatus.CANCELLED);
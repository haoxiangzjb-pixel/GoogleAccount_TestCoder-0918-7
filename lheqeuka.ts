/**
 * 枚举表示订单状态
 */
export enum OrderStatus {
  PENDING = 'PENDING',        // 待处理
  CONFIRMED = 'CONFIRMED',    // 已确认
  SHIPPED = 'SHIPPED',        // 已发货
  DELIVERED = 'DELIVERED',    // 已送达
  CANCELLED = 'CANCELLED',    // 已取消
  REFUNDED = 'REFUNDED'       // 已退款
}

// 示例使用
console.log('订单状态枚举定义:');
console.log(OrderStatus.PENDING);   // 输出: PENDING
console.log(OrderStatus.CONFIRMED); // 输出: CONFIRMED
console.log(OrderStatus.SHIPPED);   // 输出: SHIPPED
console.log(OrderStatus.DELIVERED); // 输出: DELIVERED
console.log(OrderStatus.CANCELLED); // 输出: CANCELLED
console.log(OrderStatus.REFUNDED);  // 输出: REFUNDED
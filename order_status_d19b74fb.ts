/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /** 待支付 */
  Pending = 'pending',
  /** 已支付 */
  Paid = 'paid',
  /** 已发货 */
  Shipped = 'shipped',
  /** 已完成 */
  Completed = 'completed',
  /** 已取消 */
  Cancelled = 'cancelled',
  /** 已退款 */
  Refunded = 'refunded'
}

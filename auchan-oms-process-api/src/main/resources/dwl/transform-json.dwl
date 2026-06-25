%dw 2.0
output application/json

var rows = vars.customerOrders default []

---
{
    data: {
        totalCustomers: sizeOf(rows groupBy $.CUSTOMER_ID),

        customers:
            (rows groupBy $.CUSTOMER_ID)
            pluck ((customerRows, customerId) -> {

                customerId: customerId,

                firstName: customerRows[0].FIRST_NAME,

                lastName: customerRows[0].LAST_NAME,

                email: customerRows[0].EMAIL,

                orders:
                    (customerRows groupBy $.ORDER_ID)
                    pluck ((orderRows, orderId) -> {

                        orderId: orderId,

                        orderDate: orderRows[0].ORDER_DATE,

                        totalAmount: orderRows[0].TOTAL_AMOUNT
                    })
            })
    }
}
# Workflow Examples

Real-world examples of using Claude Skills in your development workflow.

## Example 1: Test-Driven Development

Using the `test-driven-development` skill for a new feature.

```
User: /test-driven-development

User: I need to implement a function that validates Brazilian CPF numbers.

AI: Following TDD, I'll first write a failing test:

```python
# tests/test_cpf_validator.py
import pytest
from validators import validate_cpf

class TestCPFValidator:
    def test_valid_cpf_returns_true(self):
        assert validate_cpf("123.456.789-09") == True

    def test_invalid_cpf_returns_false(self):
        assert validate_cpf("111.111.111-11") == False

    def test_empty_cpf_returns_false(self):
        assert validate_cpf("") == False
```

Now running the test to confirm it fails (RED phase)...
```

## Example 2: Code Review Request

Using `requesting-code-review` after implementing a feature.

```
User: /requesting-code-review

User: I've implemented the user authentication module. Please review.

AI: I'll dispatch a code review agent with the following context:

**Files Changed:**
- src/auth/login.py
- src/auth/jwt_handler.py
- tests/test_auth.py

**Review Focus:**
1. Security: JWT implementation, password handling
2. Error handling: Edge cases
3. Test coverage: Missing scenarios

[Dispatching review agent...]
```

## Example 3: Systematic Debugging

Using `systematic-debugging` for a production issue.

```
User: /systematic-debugging

User: Users are reporting intermittent 500 errors on the checkout API.

AI: Starting systematic debugging process:

**Step 1: Gather Evidence**
- Error frequency: Intermittent
- Affected endpoint: /api/checkout
- Error type: 500 Internal Server Error

**Step 2: Hypotheses**
1. Database connection pool exhaustion
2. Race condition in inventory check
3. External payment API timeout

**Step 3: Investigation**
Let me check the logs and recent changes...

[Gathering evidence before proposing any fix...]
```

## Example 4: Brainstorming Session

Using `brainstorming` for a new feature design.

```
User: /brainstorming

User: We need to add a notification system to our e-commerce platform.

AI: Let's brainstorm the notification system design:

**Questions to Consider:**
1. What notification channels? (Email, SMS, Push, In-app)
2. Real-time vs. batched delivery?
3. User preferences and opt-out?

**Architecture Options:**

| Option | Pros | Cons |
|--------|------|------|
| Event-driven (Kafka) | Scalable, decoupled | Complex setup |
| Queue-based (RabbitMQ) | Simple, reliable | Less scalable |
| Direct API calls | Immediate | Tightly coupled |

**Recommendation:** Event-driven with fallback queue...
```

## Example 5: ABP Framework Development

Using `abp-ddd` for domain layer design.

```
User: /abp-ddd

User: I need to model an Order aggregate with OrderItems.

AI: Following DDD patterns with ABP:

```csharp
// Domain/Orders/Order.cs
public class Order : FullAuditedAggregateRoot<Guid>
{
    public Guid CustomerId { get; private set; }
    public OrderStatus Status { get; private set; }
    public Money TotalAmount { get; private set; }

    private readonly List<OrderItem> _items = new();
    public IReadOnlyCollection<OrderItem> Items => _items.AsReadOnly();

    private Order() { } // EF Core

    public Order(Guid id, Guid customerId) : base(id)
    {
        CustomerId = customerId;
        Status = OrderStatus.Pending;
        TotalAmount = Money.Zero;
    }

    public void AddItem(Guid productId, int quantity, Money unitPrice)
    {
        var item = new OrderItem(Id, productId, quantity, unitPrice);
        _items.Add(item);
        RecalculateTotal();
    }

    private void RecalculateTotal()
    {
        TotalAmount = _items.Sum(x => x.TotalPrice);
    }
}
```

**Key DDD Principles Applied:**
1. Aggregate root controls all modifications
2. Private setters enforce invariants
3. Domain events for side effects
```

## Example 6: Caveman Mode

Using `caveman` for token-efficient communication.

```
User: /caveman

AI: caveman mode ON. compress all output ~75%. drop filler.

User: Explain microservices architecture.

AI: microservices = small independent services. each owns data+logic.

benefits:
- scale individual parts
- deploy independent
- tech diversity ok

drawbacks:
- network complexity
- distributed transactions hard
- debugging harder

use when: large team, need scale, ok with ops overhead
avoid when: small team, simple app, tight budget
```

## Example 7: SQL Optimization

Using `sql-optimization` for slow queries.

```
User: /sql-optimization

User: This query is taking 30 seconds:
SELECT * FROM orders o
JOIN order_items oi ON o.id = oi.order_id
WHERE o.created_at > '2024-01-01'
ORDER BY o.total_amount DESC

AI: **Analysis:**

1. **Missing Index**: `created_at` needs index
2. **SELECT ***: Fetching unnecessary columns
3. **No LIMIT**: Potentially large result set

**Optimized Query:**

```sql
SELECT
    o.id,
    o.customer_id,
    o.total_amount,
    o.created_at,
    COUNT(oi.id) as item_count
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
WHERE o.created_at > '2024-01-01'
GROUP BY o.id, o.customer_id, o.total_amount, o.created_at
ORDER BY o.total_amount DESC
LIMIT 100;
```

**Recommended Index:**

```sql
CREATE INDEX idx_orders_created_at ON orders(created_at);
CREATE INDEX idx_orders_total_amount ON orders(total_amount DESC);
```

**Expected Improvement:** 30s → <500ms
```

## Tips for Using Skills

1. **Invoke Early**: Use skills at the start of a task
2. **Combine Skills**: Use multiple skills for complex work
3. **Trust the Process**: Let the skill guide the workflow
4. **Provide Context**: Give enough information for the skill to work

## Skill Combinations

| Task | Skills to Combine |
|------|-------------------|
| New Feature | `brainstorming` → `writing-plans` → `test-driven-development` |
| Bug Fix | `systematic-debugging` → `verification-before-completion` |
| Code Review | `requesting-code-review` → `receiving-code-review` |
| Performance | `sql-optimization` → `performance-optimization` |
| ABP Development | `abp-ddd` → `abp-ef-core` → `abp-testing` |

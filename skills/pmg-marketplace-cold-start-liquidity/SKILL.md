---
name: pmg-marketplace-cold-start-liquidity
description: >-
  Use when: Launching a new two-sided marketplace (buyers/sellers, hosts/guests, talent/clients) from zero. Designs focused launch strategies for two-sided marketplaces and network-effect products by constraining initial geography or niche, subsidizing the constrained side, and tracking true match liquidity. Produces: Minimum Viable Wedge definition (geography/category/persona) and expansion gate criteria. | Kích hoạt khi cần: Giải bài toán khởi động lạnh (Cold-Start) và thanh khoản sàn giao dịch hai chiều - Thiết kế chiến lược ra mắt tập trung cho sàn giao dịch hai chiều và sản phẩm hiệu ứng mạng bằng cách khoanh vùng địa lý hoặc ngách hẹp, trợ giá bên khan hiếm và đo lường thanh khoản khớp nối thực tế..
---

# Solving Two-Sided Marketplace Cold-Start and Liquidity Challenges (Giải bài toán khởi động lạnh (Cold-Start) và thanh khoản sàn giao dịch hai chiều)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Product Management & Agile | **Repository:** `vbc-official/pmg-marketplace-cold-start-liquidity`
> **VI Summary:** Thiết kế chiến lược ra mắt tập trung cho sàn giao dịch hai chiều và sản phẩm hiệu ứng mạng bằng cách khoanh vùng địa lý hoặc ngách hẹp, trợ giá bên khan hiếm và đo lường thanh khoản khớp nối thực tế.

## 1. When to Use / Khi nào kích hoạt
- Launching a new two-sided marketplace (buyers/sellers, hosts/guests, talent/clients) from zero.
- Expanding an existing marketplace into a new city, vertical, or category that currently lacks density.
- Diagnosing why marketplace GMV is stalled despite growing signups on one or both sides.
- Choosing which side of the network to acquire first and how to engineer single-player utility.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Never launch a global horizontal marketplace on day one; win hyper-local or hyper-niche density first ('bowling pin' strategy).
- Identify and subsidize the harder-to-acquire (constrained) side until organic pull takes over.
- Liquidity is the #1 metric: measure time-to-match and search-fill rate, not vanity registered user counts.
- Give the supply side single-player SaaS utility ('Come for the tool, stay for the network') to survive early low demand.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Supply & Demand Sides** | Who provides value, who consumes it, and which side is scarcer or harder to retain. |
| **Transaction Type & Frequency** | Average order value (AOV), repeat frequency, and whether matching is geographic or global. |
| **Current Funnel & Liquidity Data** | Existing listings, search queries with zero results, match conversion rate, and time-to-first-transaction. |
| **Launch Constraints** | Available ops/marketing budget, trust/safety requirements, and target launch wedge. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
### Step 1: Pick the Minimum Viable Wedge
  - Constrain the initial market by geography, category, or time window until 10x density is achievable.
  - Verify the wedge has sufficient repeat frequency and pain to sustain organic word-of-mouth.

### Step 2: Identify the Constrained Side and Seed Supply
  - Determine whether supply or demand is the bottleneck and focus 80% of early acquisition there.
  - Use non-scalable seeding tactics: manual curation, single-player SaaS tools, or piggybacking on existing directories/communities.

### Step 3: Engineer Trust, Matching, and Time-to-First-Win
  - Design fast matching (curated recommendations or instant booking) so buyers do not face empty search results.
  - Add trust primitives (verified profiles, escrow, reviews, guarantees) to overcome stranger anxiety.

### Step 4: Instrument True Liquidity Metrics
  - Track Buyer Liquidity (search-to-match rate, zero-result search %) and Seller Liquidity (utilization rate, time-to-first-payout).
  - Set a strict density threshold before expanding to the next city or category.

### Step 5: Prevent Disintermediation and Scale
  - Ensure on-platform value (payments, insurance, workflow tools, reputation) exceeds the take rate so repeat users do not bypass the platform.
  - Replicate the validated wedge playbook into adjacent bowling-pin segments.

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Liquidity Definition: `Buyer Liquidity = (Searches/Requests resulting in a transaction within T hours) / Total Searches`.
- Single-Player Utility Rule: Supply must get immediate standalone value (scheduling, invoicing, portfolio) even with 0 marketplace demand.
- Expansion Gate: Do not open Market N+1 until Market N hits sustainable liquidity (e.g., >= 40% match rate and positive unit economics).
- Take-Rate Justification: Platform value (trust, discovery, tooling) must visibly exceed the commission fee or users will disintermediate.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Spreading marketing budget across 50 cities/categories at once, resulting in empty shelves everywhere.
- [!] Celebrating total signups while 70% of buyer searches return zero available matches.
- [!] Charging a high take rate before delivering reliable repeat demand or workflow protection.
- [!] Ignoring supply quality in early seeding, causing first-time buyers to have bad experiences and churn.

### Verification Checklist
- [ ] Minimum Viable Wedge definition (geography/category/persona) and expansion gate criteria.
- [ ] Supply-seeding and single-player utility playbook for the constrained side.
- [ ] Liquidity dashboard spec tracking search-fill rate, time-to-match, and seller time-to-first-payout.
- [ ] Trust, safety, and anti-disintermediation mechanism checklist.

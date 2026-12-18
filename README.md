# Solving Two-Sided Marketplace Cold-Start and Liquidity Challenges (Giải bài toán khởi động lạnh (Cold-Start) và thanh khoản sàn giao dịch hai chiều)

> **Category / Danh mục:** Product Management & Agile | **Repository:** `vbc-official/pmg-marketplace-cold-start-liquidity` | **License:** MIT

- **EN:** Designs focused launch strategies for two-sided marketplaces and network-effect products by constraining initial geography or niche, subsidizing the constrained side, and tracking true match liquidity.
- **VI:** **Giải bài toán khởi động lạnh (Cold-Start) và thanh khoản sàn giao dịch hai chiều** - Thiết kế chiến lược ra mắt tập trung cho sàn giao dịch hai chiều và sản phẩm hiệu ứng mạng bằng cách khoanh vùng địa lý hoặc ngách hẹp, trợ giá bên khan hiếm và đo lường thanh khoản khớp nối thực tế.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Solving Two-Sided Marketplace Cold-Start and Liquidity Challenges** (**Giải bài toán khởi động lạnh (Cold-Start) và thanh khoản sàn giao dịch hai chiều**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Launching a new two-sided marketplace (buyers/sellers, hosts/guests, talent/clients) from zero.
- Expanding an existing marketplace into a new city, vertical, or category that currently lacks density.
- Diagnosing why marketplace GMV is stalled despite growing signups on one or both sides.
- Choosing which side of the network to acquire first and how to engineer single-player utility.

**Sample Prompts (EN / VI):**
- *"Use `pmg-marketplace-cold-start-liquidity` to execute Solving Two-Sided Marketplace Cold-Start and Liquidity Challenges for my current project."*
- *"Áp dụng skill `pmg-marketplace-cold-start-liquidity` (Giải bài toán khởi động lạnh (Cold-Start) và thanh khoản sàn giao dịch hai chiều) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Solving Two-Sided Marketplace Cold-Start and Liquidity Challenges."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Never launch a global horizontal marketplace on day one; win hyper-local or hyper-niche density first ('bowling pin' strategy).
- Identify and subsidize the harder-to-acquire (constrained) side until organic pull takes over.
- Liquidity is the #1 metric: measure time-to-match and search-fill rate, not vanity registered user counts.
- Give the supply side single-player SaaS utility ('Come for the tool, stay for the network') to survive early low demand.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Supply & Demand Sides** | Who provides value, who consumes it, and which side is scarcer or harder to retain. |
| **Transaction Type & Frequency** | Average order value (AOV), repeat frequency, and whether matching is geographic or global. |
| **Current Funnel & Liquidity Data** | Existing listings, search queries with zero results, match conversion rate, and time-to-first-transaction. |
| **Launch Constraints** | Available ops/marketing budget, trust/safety requirements, and target launch wedge. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Supply & Demand Sides": "<Who provides value, who consumes it, and which s>",
  "Transaction Type & Frequency": "<Average order value (AOV), repeat frequency, and>",
  "Current Funnel & Liquidity Data": "<Existing listings, search queries with zero resu>",
  "Launch Constraints": "<Available ops/marketing budget, trust/safety req>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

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

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Liquidity Definition: `Buyer Liquidity = (Searches/Requests resulting in a transaction within T hours) / Total Searches`.
- Single-Player Utility Rule: Supply must get immediate standalone value (scheduling, invoicing, portfolio) even with 0 marketplace demand.
- Expansion Gate: Do not open Market N+1 until Market N hits sustainable liquidity (e.g., >= 40% match rate and positive unit economics).
- Take-Rate Justification: Platform value (trust, discovery, tooling) must visibly exceed the commission fee or users will disintermediate.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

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

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pmg-marketplace-cold-start-liquidity.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pmg-marketplace-cold-start-liquidity` (Windows) or `~/.gemini/config/plugins/pmg-marketplace-cold-start-liquidity` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pmg-marketplace-cold-start-liquidity/` into `.agents/skills/pmg-marketplace-cold-start-liquidity` or `.claude/skills/pmg-marketplace-cold-start-liquidity`.

### Repository Layout / Cấu trúc tệp
```text
pmg-marketplace-cold-start-liquidity/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pmg-marketplace-cold-start-liquidity/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).

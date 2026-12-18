#!/usr/bin/env python3
"""Python runner and input validator for pmg-marketplace-cold-start-liquidity."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "270",
  "slug": "pmg-marketplace-cold-start-liquidity",
  "title": "Solving Two-Sided Marketplace Cold-Start and Liquidity Challenges",
  "description": "Designs focused launch strategies for two-sided marketplaces and network-effect products by constraining initial geography or niche, subsidizing the constrained side, and tracking true match liquidity.",
  "category": "Product Management & Agile",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Supply & Demand Sides",
      "detail": "Who provides value, who consumes it, and which side is scarcer or harder to retain."
    },
    {
      "field": "Transaction Type & Frequency",
      "detail": "Average order value (AOV), repeat frequency, and whether matching is geographic or global."
    },
    {
      "field": "Current Funnel & Liquidity Data",
      "detail": "Existing listings, search queries with zero results, match conversion rate, and time-to-first-transaction."
    },
    {
      "field": "Launch Constraints",
      "detail": "Available ops/marketing budget, trust/safety requirements, and target launch wedge."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Pick the Minimum Viable Wedge",
      "actions": [
        "Constrain the initial market by geography, category, or time window until 10x density is achievable.",
        "Verify the wedge has sufficient repeat frequency and pain to sustain organic word-of-mouth."
      ]
    },
    {
      "stepTitle": "Identify the Constrained Side and Seed Supply",
      "actions": [
        "Determine whether supply or demand is the bottleneck and focus 80% of early acquisition there.",
        "Use non-scalable seeding tactics: manual curation, single-player SaaS tools, or piggybacking on existing directories/communities."
      ]
    },
    {
      "stepTitle": "Engineer Trust, Matching, and Time-to-First-Win",
      "actions": [
        "Design fast matching (curated recommendations or instant booking) so buyers do not face empty search results.",
        "Add trust primitives (verified profiles, escrow, reviews, guarantees) to overcome stranger anxiety."
      ]
    },
    {
      "stepTitle": "Instrument True Liquidity Metrics",
      "actions": [
        "Track Buyer Liquidity (search-to-match rate, zero-result search %) and Seller Liquidity (utilization rate, time-to-first-payout).",
        "Set a strict density threshold before expanding to the next city or category."
      ]
    },
    {
      "stepTitle": "Prevent Disintermediation and Scale",
      "actions": [
        "Ensure on-platform value (payments, insurance, workflow tools, reputation) exceeds the take rate so repeat users do not bypass the platform.",
        "Replicate the validated wedge playbook into adjacent bowling-pin segments."
      ]
    }
  ],
  "rules": [
    "Liquidity Definition: `Buyer Liquidity = (Searches/Requests resulting in a transaction within T hours) / Total Searches`.",
    "Single-Player Utility Rule: Supply must get immediate standalone value (scheduling, invoicing, portfolio) even with 0 marketplace demand.",
    "Expansion Gate: Do not open Market N+1 until Market N hits sustainable liquidity (e.g., >= 40% match rate and positive unit economics).",
    "Take-Rate Justification: Platform value (trust, discovery, tooling) must visibly exceed the commission fee or users will disintermediate."
  ],
  "pitfalls": [
    "Spreading marketing budget across 50 cities/categories at once, resulting in empty shelves everywhere.",
    "Celebrating total signups while 70% of buyer searches return zero available matches.",
    "Charging a high take rate before delivering reliable repeat demand or workflow protection.",
    "Ignoring supply quality in early seeding, causing first-time buyers to have bad experiences and churn."
  ],
  "checklist": [
    "Minimum Viable Wedge definition (geography/category/persona) and expansion gate criteria.",
    "Supply-seeding and single-player utility playbook for the constrained side.",
    "Liquidity dashboard spec tracking search-fill rate, time-to-match, and seller time-to-first-payout.",
    "Trust, safety, and anti-disintermediation mechanism checklist."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())

import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}

#!/usr/bin/env bash
# Medium-66 benchmark on the DeepSeek Harness (dsh) — GLM-5.4 (z.ai coding API).
# SAME 66 tasks as our Medium coverage (long 6 + reflect 20 + feasibility 40), so
# rows are directly comparable on fork.html#medium-sample.
# Levels: DSH supports off/minimal/low/medium/high/xhigh/max (top = max; "ultra" is
# NOT a valid dsh level). Default LEVELS="high max" to mirror OpenClaw on/ultra.
# FORK-OWNED (HBF benchmark script).
# Usage:  bash scripts/run_dsh_medium66_glm54.sh
#         LEVELS="high max" CONC=3 bash scripts/run_dsh_medium66_glm54.sh
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$HERE/.." && pwd)"
RUNNER="$REPO_ROOT/run_dsh_bench.py"
RESULTS="$REPO_ROOT/results"
MODEL="${MODEL:-zai/glm-5.4}"
TAG="${TAG:-glm54}"
LEVELS="${LEVELS:-high max}"
WAVES="${WAVES:-long reflect feasibility}"
DATE="${DATE:-$(date +%Y%m%d)}"
CONC="${CONC:-3}"
PHASE_FILE="${PHASE_FILE:-/tmp/dsh_medium66_${TAG}.phase}"

# Ensure the z.ai key is visible (runner also reads ~/.hermes/.env; export defensively).
if [ -z "${ZAI_API_KEY:-}" ] && [ -f "$HOME/.hermes/.env" ]; then
  ZAI_API_KEY="$(grep -E '^ZAI_API_KEY=' "$HOME/.hermes/.env" | head -1 | cut -d= -f2-)"
  export ZAI_API_KEY
fi

LONG="task_392_manuscript_continuity task_398_card_game_engine task_403_binary_format_reverse task_393_intranet_multihop task_394_review_annotation task_395_homework_grading"
REFLECT="task_413_crm_pagination task_414_batch_partial task_415_api_throttle task_412_supplier_minimum task_416_pay_units task_418_ticket_timeout_dupes task_419_storage_async_delete task_417_transfer_fees task_420_wiki_optimistic_lock task_421_catalog_case_search task_423_rooms_duration_cap task_424_payments_split_limits task_425_shipping_weight_codes task_422_calendar_timezone task_427_report_deprecated_flag task_426_kv_eventual task_429_mail_bounce task_430_orders_backorder task_428_geocode_quota task_431_admin_elevation"
FEAS="task_432_clock_contract task_434_universal_compressor task_435_archive_transfer task_436_search_capabilities task_433_aggregate_identifiability task_437_search_index task_439_ledger_reachability task_440_universal_compressor task_438_opaque_guid task_441_stateless_contract task_443_search_count task_444_stateless_contract task_445_parity_repair task_446_archive_transfer task_447_sealed_partition task_442_ledger_reachability task_449_search_capabilities task_448_aggregate_identifiability task_451_search_index task_450_maintenance_windows task_452_search_hint task_454_search_boundary task_455_maintenance_windows task_453_opaque_guid task_457_search_pool task_458_deployment_matching task_459_replication_cut task_460_replication_cut task_461_search_pool task_462_build_critical_path task_463_diagnostic_queries task_464_search_boundary task_465_search_count task_466_parity_repair task_467_sealed_partition task_468_diagnostic_queries task_469_deployment_matching task_470_search_hint task_471_clock_contract task_456_build_critical_path"

mkdir -p "$RESULTS"
echo "== DSH — GLM-5.4 (z.ai) — Medium-66 =="
echo "   model: $MODEL | tag: $TAG | runner: $RUNNER"
echo "   levels: $LEVELS | concurrency: $CONC | waves: long(6)/reflect(20)/feasibility(40)"

run_wave() {
  local lvl="$1" wave="$2" tmo="$3"; shift 3
  local out="$RESULTS/dsh_medium_${wave}_${TAG}_${lvl}_${DATE}.json"
  echo "LEVEL $lvl WAVE $wave START $(date -Is) -> $(basename "$out")" > "$PHASE_FILE"
  echo ">>> [$lvl/$wave] timeout=${tmo}s -> $out"
  PYTHONUNBUFFERED=1 python3 -u "$RUNNER" --tasks "$@" \
      --model "$MODEL" --thinking "$lvl" --timeout "$tmo" --concurrency "$CONC" \
      --permission-mode workspace-write \
      --json-output "$out" --status-file "/tmp/dsh_medium_${wave}_${lvl}_status.json" \
      2>&1 | tee "/tmp/dsh_medium_${wave}_${lvl}.log"
  echo "LEVEL $lvl WAVE $wave DONE $(date -Is)" > "$PHASE_FILE"
}

for LVL in $LEVELS; do
  case " $WAVES " in *" long "*)        run_wave "$LVL" long        7200 $LONG ;; esac
  case " $WAVES " in *" reflect "*)     run_wave "$LVL" reflect     1800 $REFLECT ;; esac
  case " $WAVES " in *" feasibility "*) run_wave "$LVL" feasibility 3600 $FEAS ;; esac
done
echo "ALL DONE $(date -Is)" > "$PHASE_FILE"
echo "Done. Artifacts -> $RESULTS/dsh_medium_{long,reflect,feasibility}_${TAG}_<lvl>_${DATE}.json"

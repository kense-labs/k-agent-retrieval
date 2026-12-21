namespace agent_retrieval;

import std;
import .internal.agent_retrieval_core;

struct ContextBundle {
    ok:             bool = false,
    rc:             i64  = 0,
    selected_count: i64  = 0,
    used_tokens:    i64  = 0,
    top_chunk:      i64  = -1,
}

inline fn retrieval_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid retrieval chunks (1..16) or max_tokens budget";
}

inline fn assemble_context(scores: const f64[:], chunk_tokens: const i64[:], max_tokens: i64) -> ContextBundle {
    let n = scores.len;
    if n < 1 || n > 16 || chunk_tokens.len != n || max_tokens < 1 {
        return ContextBundle { ok: false, rc: 1, .. };
    }
    var lsc: f64[16] = [0.0; 16];
    var lct: i64[16] = [0; 16];
    for i in 0..n {
        if chunk_tokens[i] < 1 { return ContextBundle { ok: false, rc: 1, .. }; }
        lsc[i & 15] = scores[i];
        lct[i & 15] = chunk_tokens[i];
    }
    var order: i64[16] = [0; 16];
    agent_retrieval_core::sort_by_score_desc(lsc, order, n);
    var used:  i64 = 0;
    var cnt:   i64 = 0;
    var top_c: i64 = -1;
    let chunk_tokens = lct;
    for k in 0..n {
        let idx = order[k & 15] & 15;
        if used + chunk_tokens[idx] <= max_tokens {
            used += chunk_tokens[idx];
            if cnt == 0 { top_c = idx; }
            cnt += 1;
        }
    }
    return ContextBundle { ok: true, rc: 0, selected_count: cnt, used_tokens: used, top_chunk: top_c };
}

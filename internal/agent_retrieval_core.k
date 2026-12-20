namespace agent_retrieval_core;

import std;

fn sort_by_score_desc(scores: const f64[:], order: i64[:], n: i64) {
    for i in 0..n { order[i] = i; }
    for i in 0..n {
        for j in (i + 1)..n {
            if scores[order[j]] > scores[order[i]] {
                let t = order[i]; order[i] = order[j]; order[j] = t;
            }
        }
    }
}

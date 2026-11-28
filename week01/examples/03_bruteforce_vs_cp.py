#!/usr/bin/env python3
"""
Week 1 · ตัวอย่างที่ 5: Brute force vs. Constraint solver

สุ่มกราฟ n โหนด แล้วถามว่า "ระบายด้วย k สีได้ไหม?"
  - brute force: ลองทุกการระบายสี  k^n  แบบ จนเจอคำตอบ (หรือครบทุกแบบ)
  - MiniZinc   : ส่งโมเดล coloring_generic.mzn ให้ solver

รัน:  python3 03_bruteforce_vs_cp.py
      python3 03_bruteforce_vs_cp.py --solver chuffed
"""
import argparse
import itertools
import os
import random
import subprocess
import tempfile
import time

HERE = os.path.dirname(os.path.abspath(__file__))
MODEL = os.path.join(HERE, "coloring_generic.mzn")
BRUTE_LIMIT = 5e7          # ไม่ลอง brute force ถ้า k^n เกินค่านี้


def random_graph(n, avg_degree, seed):
    rnd = random.Random(seed)
    p = avg_degree / (n - 1)
    return [(i, j) for i in range(n) for j in range(i + 1, n) if rnd.random() < p]


def brute_force(n, k, edges):
    tried = 0
    for colors in itertools.product(range(k), repeat=n):
        tried += 1
        if all(colors[a] != colors[b] for a, b in edges):
            return True, tried
    return False, tried


def minizinc(n, k, edges, solver):
    dzn = "n = %d;\nk = %d;\nm = %d;\nedges = [|%s|];\n" % (
        n, k, len(edges), "|".join("%d,%d" % (a + 1, b + 1) for a, b in edges))
    with tempfile.NamedTemporaryFile("w", suffix=".dzn", delete=False) as f:
        f.write(dzn)
        path = f.name
    try:
        out = subprocess.run(["minizinc", "--solver", solver, MODEL, path],
                             capture_output=True, text=True, timeout=120).stdout
    finally:
        os.remove(path)
    return "UNSATISFIABLE" not in out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--solver", default="gecode")
    ap.add_argument("--k", type=int, default=3)
    ap.add_argument("--degree", type=float, default=3.0)
    args = ap.parse_args()

    print(f"k = {args.k} สี, average degree ≈ {args.degree}, solver = {args.solver}\n")
    print(f"{'n':>4} {'k^n':>14} {'brute (s)':>10} {'tried':>12} {'MiniZinc (s)':>13}  result")
    for n in [8, 10, 12, 14, 16, 30, 100, 300]:
        edges = random_graph(n, args.degree, seed=n)
        space = args.k ** n
        if space <= BRUTE_LIMIT:
            t0 = time.perf_counter()
            ok_bf, tried = brute_force(n, args.k, edges)
            t_bf, tried_s = f"{time.perf_counter() - t0:10.2f}", f"{tried:12,}"
        else:
            ok_bf, t_bf, tried_s = None, f"{'(skip)':>10}", f"{'-':>12}"
        t0 = time.perf_counter()
        ok_mz = minizinc(n, args.k, edges, args.solver)
        t_mz = time.perf_counter() - t0
        assert ok_bf is None or ok_bf == ok_mz
        print(f"{n:4} {space:14.3g} {t_bf} {tried_s} {t_mz:13.2f}  "
              f"{'colorable' if ok_mz else 'NOT colorable'}")


if __name__ == "__main__":
    main()

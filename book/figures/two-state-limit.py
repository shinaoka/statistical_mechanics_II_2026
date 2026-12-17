"""極限の順序 (第10回小テスト解説: two-state-limit.svg) を作る.

使い方: python3 book/figures/two-state-limit.py
"""
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

plt.rcParams["font.family"] = "Hiragino Sans"
plt.rcParams["font.size"] = 11
plt.rcParams["axes.unicode_minus"] = True
OUT = Path(__file__).parent
COLORS = ["#1f4e79", "#4d6b2f", "#b03a2e"]

x = np.linspace(-1.5, 1.5, 601)  # x = mu_B B / (k_B T)

fig, ax = plt.subplots(figsize=(5.6, 3.6))

ax.axhline(0, color="gray", lw=0.7)
ax.axvline(0, color="gray", lw=0.7)
ax.axhline(1, color="gray", lw=0.7, ls=":")
ax.axhline(-1, color="gray", lw=0.7, ls=":")

for n, c, lw in ((1, COLORS[0], 1.8), (10, COLORS[1], 2.0), (100, COLORS[2], 2.2)):
    ax.plot(x, np.tanh(n * x), color=c, lw=lw, label=rf"$N = {n}$")

# 原点 (B=0) を強調
ax.plot([0], [0], "o", color="black", ms=5.5, zorder=5)
ax.annotate(
    "どの有限の $N$ でも\n$B=0$ では $m=0$",
    xy=(0, 0),
    xytext=(0.38, -0.58),
    fontsize=9.5,
    arrowprops=dict(arrowstyle="->", color="black", lw=0.9),
)

# B > 0 を固定して N -> inf
b_fix = 0.18
ax.axvline(b_fix, color=COLORS[2], lw=0.9, ls="--", alpha=0.6)
ax.annotate(
    "",
    xy=(b_fix, 0.96),
    xytext=(b_fix, np.tanh(1 * b_fix) + 0.04),
    arrowprops=dict(arrowstyle="->", color=COLORS[2], lw=1.6),
)
ax.text(
    b_fix + 0.07,
    0.81,
    "$B>0$ を固定して\n$N\\to\\infty$ で $m\\to 1$",
    color=COLORS[2],
    fontsize=9.2,
    va="center",
)

ax.set_xlabel(r"磁場 $\mu_\mathrm{B} B / (k_\mathrm{B} T)$")
ax.set_ylabel(r"1個あたりの磁化 $m$")
ax.set_xlim(-1.4, 1.4)
ax.set_ylim(-1.18, 1.18)
ax.set_yticks([-1, 0, 1])
ax.legend(frameon=False, fontsize=10, loc="upper left")
fig.tight_layout()
fig.savefig(OUT / "two-state-limit.svg")
plt.close(fig)

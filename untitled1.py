# -*- coding: utf-8 -*-
"""
Created on Mon Dec 14 15:12:28 2026

@author: Nati
"""

import matplotlib.pyplot as plt
import numpy as np

plt.rcParams["axes.spines.top"] = False
plt.rcParams["axes.spines.right"] = False

queries = ["Q0", "Q1", "Q2", "Q3", "Q4"]
x = np.arange(len(queries))
w = 0.35

# Date din testele music_store (20 rulări: timp mediu ms, timp maxim ms, throughput req/s)
avg_oracle = [1.0, 2.0, 1.0, 1.5, 1.0]
avg_mongo = [2.65, 4.10, 4.05, 3.00, 4.60]

max_oracle = [20, 30, 20, 20, 20]
max_mongo = [4, 5, 5, 4, 8]

tput_oracle = [1000, 500, 1000, 666.67, 1000]
tput_mongo = [377.36, 243.90, 246.91, 333.33, 217.39]

# Latență medie inițială (5 rulări)
init_oracle = [39, 50, 68, 53, 36]
init_mongo = [11.40, 10.40, 7.80, 3.60, 6.00]


def bare_comparative(ax, val_oracle, val_mongo, titlu, eticheta_y, fmt="{:.1f}"):
    b1 = ax.bar(x - w / 2, val_oracle, w, label="Oracle SQL", color="#C74634")
    b2 = ax.bar(x + w / 2, val_mongo, w, label="MongoDB", color="#00684A")
    ax.set_title(titlu)
    ax.set_ylabel(eticheta_y)
    ax.set_xticks(x)
    ax.set_xticklabels(queries)
    ax.legend()
    ax.grid(axis="y", linestyle="--", alpha=0.4)

    for bare in (b1, b2):
        for r in bare:
            ax.text(
                r.get_x() + r.get_width() / 2,
                r.get_height(),
                fmt.format(r.get_height()),
                ha="center",
                va="bottom",
                fontsize=8,
            )


# Grafic 1: Timp mediu și Throughput (20 rulări)
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12, 4.8))
bare_comparative(ax1, avg_oracle, avg_mongo, "Timp mediu de răspuns (20 rulări)", "ms", "{:.2f}")
bare_comparative(ax2, tput_oracle, tput_mongo, "Throughput (20 rulări)", "req/s", "{:.0f}")
plt.tight_layout()
plt.savefig("grafic_1_performanta.png", dpi=300)
plt.show()

# Grafic 2: Latență inițială (5 rulări) și Timp maxim (20 rulări)
fig, (ax3, ax4) = plt.subplots(1, 2, figsize=(12, 4.8))
bare_comparative(ax3, init_oracle, init_mongo, "Latență medie inițială (5 rulări)", "ms", "{:.1f}")
bare_comparative(ax4, max_oracle, max_mongo, "Timp maxim înregistrat (20 rulări)", "ms", "{:.0f}")
plt.tight_layout()
plt.savefig("grafic_2_latenta_max.png", dpi=300)
plt.show()
# -*- coding: utf-8 -*-
"""
Created on Mon Dec 14 14:54:49 2026

@author: Nati
"""

import matplotlib.pyplot as plt
import numpy as np

# Stil vizual curat pentru graficele din raportul Word
plt.rcParams["figure.dpi"] = 120
plt.rcParams["axes.spines.top"] = False
plt.rcParams["axes.spines.right"] = False

# =========================================================
# 1. DATE REALE DIN TESTELE MUSIC_STORE (Q0 - Q4)
# =========================================================
queries = [
    "Q0\n(Produse cat.)",
    "Q1\n(Rating mediu)",
    "Q2\n(Comenzi/an)",
    "Q3\n(Max comanda)",
    "Q4\n(Top 3/cat.)"
]

# Latență medie inițială (5 rulări)
lat_init_oracle = [39.0, 50.0, 68.0, 53.0, 36.0]
lat_init_mongo = [11.40, 10.40, 7.80, 3.60, 6.00]

# Test de încărcare (20 rulări consecutive): Timp mediu (ms), Timp maxim (ms), Throughput (req/s)
avg_oracle = [1.0, 2.0, 1.0, 1.5, 1.0]
avg_mongo = [2.65, 4.10, 4.05, 3.00, 4.60]

max_oracle = [20.0, 30.0, 20.0, 20.0, 20.0]
max_mongo = [4.0, 5.0, 5.0, 4.0, 8.0]

tput_oracle = [1000.0, 500.0, 1000.0, 666.67, 1000.0]
tput_mongo = [377.36, 243.90, 246.91, 333.33, 217.39]

x = np.arange(len(queries))
width = 0.36

# =========================================================
# GRAFIC 1: TIMP MEDIU DE RĂSPUNS ȘI THROUGHPUT (20 RULĂRI)
# =========================================================
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(13, 5.2))
fig.suptitle("Evaluarea performanței sub încărcare (20 rulări) — music_store", fontsize=13, fontweight="bold")

# Subgrafic 1A: Timp mediu de răspuns (ms)
rects1 = ax1.bar(x - width / 2, avg_oracle, width, label="Oracle SQL (avg ms)", color="#C74634")
rects2 = ax1.bar(x + width / 2, avg_mongo, width, label="MongoDB NoSQL (avg ms)", color="#00684A")
ax1.set_title("Timp mediu de răspuns (ms)")
ax1.set_ylabel("Milisecunde (ms)")
ax1.set_xticks(x)
ax1.set_xticklabels(queries)
ax1.legend()
ax1.grid(axis="y", linestyle="--", alpha=0.4)

for r in rects1:
    ax1.annotate(f"{r.get_height():.1f}",
                 xy=(r.get_x() + r.get_width() / 2, r.get_height()),
                 xytext=(0, 3), textcoords="offset points", ha="center", va="bottom", fontsize=8)
for r in rects2:
    ax1.annotate(f"{r.get_height():.2f}",
                 xy=(r.get_x() + r.get_width() / 2, r.get_height()),
                 xytext=(0, 3), textcoords="offset points", ha="center", va="bottom", fontsize=8)

# Subgrafic 1B: Throughput (req/s)
rects3 = ax2.bar(x - width / 2, tput_oracle, width, label="Oracle SQL (req/s)", color="#C74634")
rects4 = ax2.bar(x + width / 2, tput_mongo, width, label="MongoDB NoSQL (req/s)", color="#00684A")
ax2.set_title("Throughput (cereri / secundă)")
ax2.set_ylabel("Cereri pe secundă (req/s)")
ax2.set_xticks(x)
ax2.set_xticklabels(queries)
ax2.legend()
ax2.grid(axis="y", linestyle="--", alpha=0.4)

for r in rects3:
    ax2.annotate(f"{r.get_height():.0f}",
                 xy=(r.get_x() + r.get_width() / 2, r.get_height()),
                 xytext=(0, 3), textcoords="offset points", ha="center", va="bottom", fontsize=8)
for r in rects4:
    ax2.annotate(f"{r.get_height():.1f}",
                 xy=(r.get_x() + r.get_width() / 2, r.get_height()),
                 xytext=(0, 3), textcoords="offset points", ha="center", va="bottom", fontsize=8)

plt.tight_layout()
plt.savefig("grafic_performanta_incarcare.png", dpi=300)
plt.show()

# =========================================================
# GRAFIC 2: LĂTENȚA INIȚIALĂ VS. TIMPUL MAXIM LA ÎNCĂRCARE
# =========================================================
fig, (ax3, ax4) = plt.subplots(1, 2, figsize=(13, 5.2))
fig.suptitle("Latența inițială (5 rulări) și oscilația maximă la încărcare", fontsize=13, fontweight="bold")

b1 = ax3.bar(x - width / 2, lat_init_oracle, width, label="Oracle SQL (ms)", color="#C74634")
b2 = ax3.bar(x + width / 2, lat_init_mongo, width, label="MongoDB NoSQL (ms)", color="#00684A")
ax3.set_title("Latență medie inițială — 5 rulări (ms)")
ax3.set_ylabel("Milisecunde (ms)")
ax3.set_xticks(x)
ax3.set_xticklabels(queries)
ax3.legend()
ax3.grid(axis="y", linestyle="--", alpha=0.4)

for r in b1:
    ax3.annotate(f"{r.get_height():.0f}",
                 xy=(r.get_x() + r.get_width() / 2, r.get_height()),
                 xytext=(0, 3), textcoords="offset points", ha="center", va="bottom", fontsize=8)
for r in b2:
    ax3.annotate(f"{r.get_height():.1f}",
                 xy=(r.get_x() + r.get_width() / 2, r.get_height()),
                 xytext=(0, 3), textcoords="offset points", ha="center", va="bottom", fontsize=8)

b3 = ax4.bar(x - width / 2, max_oracle, width, label="Oracle SQL max (ms)", color="#E07A5F")
b4 = ax4.bar(x + width / 2, max_mongo, width, label="MongoDB NoSQL max (ms)", color="#4EA88D")
ax4.set_title("Timp maxim înregistrat în 20 rulări (ms)")
ax4.set_ylabel("Milisecunde (ms)")
ax4.set_xticks(x)
ax4.set_xticklabels(queries)
ax4.legend()
ax4.grid(axis="y", linestyle="--", alpha=0.4)

for r in b3:
    ax4.annotate(f"{r.get_height():.0f}",
                 xy=(r.get_x() + r.get_width() / 2, r.get_height()),
                 xytext=(0, 3), textcoords="offset points", ha="center", va="bottom", fontsize=8)
for r in b4:
    ax4.annotate(f"{r.get_height():.0f}",
                 xy=(r.get_x() + r.get_width() / 2, r.get_height()),
                 xytext=(0, 3), textcoords="offset points", ha="center", va="bottom", fontsize=8)

plt.tight_layout()
plt.savefig("grafic_latenta_initiala_si_max.png", dpi=300)
plt.show()

# =========================================================
# GRAFIC 3: POZIȚIONAREA ÎN COMPROMISUL CAP VS. ACID
# =========================================================
cap_dims = ["Consistență (C / ACID)", "Disponibilitate (A)", "Protecție la partiționare (P)"]
x_cap = np.arange(len(cap_dims))
w_cap = 0.25

oracle_cap = [95, 65, 85]
mongo_maj_cap = [85, 70, 85]
mongo_w1_cap = [55, 90, 85]

fig, ax5 = plt.subplots(figsize=(9.5, 5))
c1 = ax5.bar(x_cap - w_cap, oracle_cap, w_cap, label="Oracle SQL (ACID / consistență strictă)", color="#C74634")
c2 = ax5.bar(x_cap, mongo_maj_cap, w_cap, label="MongoDB writeConcern: majority (CP)", color="#00684A")
c3 = ax5.bar(x_cap + w_cap, mongo_w1_cap, w_cap, label="MongoDB writeConcern: w:1 (AP / latență mică)", color="#74C69D")

ax5.set_title("Ilustrarea compromisurilor CAP vs. ACID în proiectul music_store", fontsize=12, fontweight="bold")
ax5.set_ylabel("Nivel de prioritizare / garanție (index 0–100)")
ax5.set_ylim(0, 112)
ax5.set_xticks(x_cap)
ax5.set_xticklabels(cap_dims)
ax5.legend()
ax5.grid(axis="y", linestyle="--", alpha=0.4)

for group in (c1, c2, c3):
    for r in group:
        ax5.annotate(f"{r.get_height()}",
                     xy=(r.get_x() + r.get_width() / 2, r.get_height()),
                     xytext=(0, 3), textcoords="offset points", ha="center", va="bottom", fontsize=8)

plt.tight_layout()
plt.savefig("grafic_compromis_cap_acid.png", dpi=300)
plt.show()
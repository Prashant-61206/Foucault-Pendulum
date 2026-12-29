<div align="center">

# 🌍 Foucault Pendulum Simulation

**Why does a swinging pendulum slowly turn, when nothing pushes it sideways?**

![MATLAB](https://img.shields.io/badge/MATLAB-orange)
![Method](https://img.shields.io/badge/Solver-RK4%20%7C%20ode45-blue)
![Course](https://img.shields.io/badge/Computational%20Mechanics--1-Semester%201-2E7D32)

B.Tech AI & Data Science • School of Artificial Intelligence<br>
Amrita Vishwa Vidyapeetham, Delhi NCR, Faridabad

</div>

---

## 📌 Overview

Earth rotates underneath a freely swinging pendulum. In our rotating frame this appears as the **Coriolis force**, which slowly turns the swing plane. This project derives the equations of motion, simulates them in MATLAB and studies how latitude changes the rotation period.

```mermaid
flowchart LR
    A[Euler-Lagrange<br/>derivation] --> B[Four first-order<br/>equations] --> C[RK4 / ode45<br/>in MATLAB] --> D[Animation and<br/>graphs]
```

## 📐 Governing equations

$$\ddot{x} - 2\omega_z\dot{y} + \omega_0^2 x = 0$$

$$\ddot{y} + 2\omega_z\dot{x} + \omega_0^2 y = 0$$

where $\omega_0 = \sqrt{g/L}$ is the swing frequency, $\omega_z = W\sin\lambda$ is the vertical component of Earth's rotation and $\lambda$ is the latitude. The swing plane completes one rotation in $T_p = 2\pi/\omega_z$.

## 📁 Files

| File | What it does |
|---|---|
| `cmend.m` | Top-view animation using our own RK4 solver, with commented parameters (L = 60 m, latitude 30°) |
| `cmendgraph.m` | Doubles the latitude from 30° to 60° at T/2, plots displacement and energy, prints a results summary |
| `Project.m` | Animation using MATLAB's `ode45` (L = 67 m, latitude 45°) |
| `CM_ENDSEM.pptx` | End-semester presentation |

## 🚀 How to run

1. Open the project folder in MATLAB.
2. Run any script from the Command Window:

```matlab
cmend          % RK4 animation
cmendgraph     % graphs and results
Project        % ode45 animation
```

No extra toolboxes are needed. Each script clears the workspace and closes open figures first.

## ⚙️ Parameters (latitude jump study)

| Parameter | Value |
|---|---|
| Gravity, g | 9.81 m/s² |
| Wire length, L | 67 m |
| Bob mass, m | 28 kg |
| Rotation rate, W | 0.02 rad/s |
| Initial state | x = 1 m, y = 0, at rest |
| RK4 time step | 0.05 s |

> **Note:** Earth's real rotation rate is 7.292 × 10⁻⁵ rad/s. We speed it up so the precession is visible in a short run.

## 📊 Results

| Quantity | Before jump (30°) | After jump (60°) |
|---|---|---|
| Plane rotation rate (rad/s) | 0.0100 | 0.0173 |
| Precession period (s) | 628.3 | 362.8 |
| Maximum \|x\| (m) | 1.0000 | 0.9988 |
| Maximum \|y\| (m) | 0.9999 | 0.9992 |
| Maximum speed (m/s) | 0.3825 | 0.3824 |
| Total energy (J) | 2.0499 | 2.0499 |

- Doubling the latitude makes the plane turn about 1.73 times faster, not twice, because the rate depends on sin λ.
- Total energy stays constant, since the Coriolis force does no work.

## 🧭 Application

The precession rate depends on latitude, so measuring how fast the swing plane turns lets you estimate the latitude of a place without GPS or stars.

## 👥 Team

| Name | Roll number | Contribution |
|---|---|---|
| Parikshit Yadav | DL.AI.U4AID26157 | Report, application, references, results, animation support |
| Prashant | DL.AI.U4AID26158 | RK4 simulation, parameter jump study, plots |
| Prisha Vaid | DL.AI.U4AID26159 | Problem statement, objectives, design, forces, vector operators, derivation, application |
| Pushkar Saw | DL.AI.U4AID26160 | Literature review |

**Subject coordinator:** Dr. Mrittunjoy Guha Majumdar<br>
**Faculty:** Dr. Rakesh Kumar

## 📚 References

1. D. Kleppner and R. J. Kolenkow, [*An Introduction to Mechanics*](https://doi.org/10.1017/CBO9781139013963), 2nd ed., 2013.
2. G. B. Arfken and H. J. Weber, [*Mathematical Methods for Physicists*](https://shop.elsevier.com/books/mathematical-methods-for-physicists-international-student-edition/arfken/978-0-12-088584-8), 6th ed., 2005.
3. E. M. Diniz, [On the Foucault pendulum](https://www.scielo.br/j/rbef/a/8dxNCsqmWQgHd6Kbj8vhxTB/?lang=en), *Rev. Bras. Ensino Fís.*, vol. 45, 2023.
4. P. Delplace and A. Venaille, [From the geometry of Foucault pendulum to the topology of planetary waves](https://comptes-rendus.academie-sciences.fr/physique/articles/10.5802/crphys.28/), *C. R. Physique*, vol. 21, 2020.

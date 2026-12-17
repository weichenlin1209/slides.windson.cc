---
title: "Exact Period of a Simple Pendulum"
author: "WEI-CHEN, LIN"
date: "2026-05-29"
theme: "seriph"
---

## Free Body Diagram and Equation of Motion

* **System**: A simple pendulum with mass $m$ and length $L$.
* Let arc length $s = L\theta$. Tangential acceleration is $s'' = L\theta''$.
* Applying Newton's Second Law:
  $$-mg\sin\theta = m\left(L\theta''\right)$$
* Yielding the nonlinear **Equation of Motion**:
  $$\theta'' = -\frac{g}{L}\sin\theta$$

## Apply Initial Condition

* Using the chain rule identities
$$
\begin{cases}
\frac{d}{dt} (\frac{1}{2}(\theta')^2) = \theta'\theta'' \\
\frac{d}{dt} (\cos\theta) = -\sin\theta\cdot\theta'
\end{cases}
$$
* Multiply the equation of motion by $\theta'$ and integrate with respect to $t$:
  $$ \frac{d}{dt} \left(\frac{1}{2}(\theta')^2 - \frac{g}{L}\cos\theta\right) = 0$$
* Let $k = \frac{2g}{L}$. Applying initial conditions $\theta(0) = \theta_0$ and $\theta'(0) = 0$:
  $$(\theta')^2 = k(\cos\theta - \cos\theta_0)$$
* Separating variables for integration:
  $$\int \frac{d\theta}{\sqrt{\cos\theta - \cos\theta_0}} = \int \sqrt{k} dt$$

## Half-Angle Substitution

* Integrate over the first quarter period ($t$ from $0$ to $\frac{T}{4}$, where $\theta$ decreases from $\theta_0$ to $0$ and $\theta' < 0$):
  $$\int_0^{T/4} \sqrt{k} dt = \int_{\theta_0}^0 \frac{d\theta}{-\sqrt{\cos\theta - \cos\theta_0}} = \int_0^{\theta_0} \frac{d\theta}{\sqrt{\cos\theta - \cos\theta_0}}$$
* Apply the half-angle formula $\cos\theta = 1 - 2\sin^2\frac{\theta}{2}$.
* Substitute and simplify:
  $$\int_0^{\theta_0} \frac{d\theta}{\sqrt{2}\sqrt{\sin^2\frac{\theta_0}{2} - \sin^2\frac{\theta}{2}}} = \sqrt{\frac{2g}{L}}\frac{T}{4}$$
* Isolating the period $T$:
  $$T = 2\sqrt{\frac{L}{g}} \int_0^{\theta_0} \frac{d\theta}{\sqrt{\sin^2\frac{\theta_0}{2} - \sin^2\frac{\theta}{2}}}$$

## Elliptic Integral Form

* Let $\alpha = \sin\frac{\theta_0}{2}$ and introduce variable $\phi$ where $\alpha\sin\phi = \sin\frac{\theta}{2}$.
* The differential becomes:
  $$d\theta = \frac{2\alpha\cos\phi}{\sqrt{1-\alpha^2\sin^2\phi}}d\phi$$
* Update integration limits: $\theta = 0 \to \phi = 0$; $\theta = \theta_0 \to \phi = \frac{\pi}{2}$.
* Substitute and simplify to find the **Complete Elliptic Integral of the First Kind**:
  $$T = 4\sqrt{\frac{L}{g}} \int_0^{\pi/2} \frac{d\phi}{\sqrt{1 - \alpha^2\sin^2\phi}}$$

## Evaluate Complete Elliptic Integral of the First Kind

* **Period Integral**:
  $$T = 4\sqrt{\frac{L}{g}} \int_0^{\pi/2} \frac{d\phi}{\sqrt{1 - \alpha^2\sin^2\phi}}, \quad \text{where } \alpha = \sin\frac{\theta_0}{2}$$
* **Series Expansion**:
  Using the Binomial expansion for $(1 - u)^{-1/2}$ where $u = \alpha^2\sin^2\phi$:
  $$(1 - \alpha^2\sin^2\phi)^{-1/2} = 1 + \frac{1}{2}\alpha^2\sin^2\phi + \frac{3}{8}\alpha^4\sin^4\phi + \frac{5}{16}\alpha^6\sin^6\phi + \dots$$

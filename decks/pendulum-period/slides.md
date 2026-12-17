---
title: "Exact Period of a Simple Pendulum"
author: "WEI-CHEN, LIN"
date: "2026-05-29"
theme: "seriph"
---

# Exact Period of a Simple Pendulum

### From the nonlinear equation of motion to an elliptic integral

WEI-CHEN, LIN

2026-05-29

---

## Equation of Motion

Consider a simple pendulum with mass $m$, length $L$, and angular displacement $\theta$.

The arc length is $s = L\theta$, so the tangential acceleration is $s'' = L\theta''$.

Applying Newton's second law in the tangential direction gives

$$
\theta'' = -\frac{g}{L}\sin\theta.
$$

---

## Energy Integral

Multiply the equation of motion by $\theta'$ and use

$$
\frac{d}{dt}\left(\frac{1}{2}(\theta')^2\right) = \theta'\theta'',
\qquad
\frac{d}{dt}(\cos\theta) = -\sin\theta\,\theta'.
$$

This gives a conserved quantity:

$$
\frac{d}{dt}\left(\frac{1}{2}(\theta')^2 - \frac{g}{L}\cos\theta\right) = 0.
$$

Let $k = \frac{2g}{L}$. With $\theta(0) = \theta_0$ and $\theta'(0) = 0$,

$$
(\theta')^2 = k(\cos\theta - \cos\theta_0).
$$

---

## Quarter-Period Integral

During the first quarter period, $\theta$ decreases from $\theta_0$ to $0$.
Separating variables gives

$$
\sqrt{k}\,\frac{T}{4}
= \int_0^{\theta_0}\frac{d\theta}{\sqrt{\cos\theta - \cos\theta_0}}.
$$

Using the half-angle identity

$$
\cos\theta = 1 - 2\sin^2\frac{\theta}{2},
$$

the period becomes

$$
T = 2\sqrt{\frac{L}{g}}
\int_0^{\theta_0}
\frac{d\theta}{\sqrt{\sin^2\frac{\theta_0}{2} - \sin^2\frac{\theta}{2}}}.
$$

---

## Elliptic Integral Form

Set $\alpha = \sin\frac{\theta_0}{2}$ and substitute
$\alpha\sin\phi = \sin\frac{\theta}{2}$.

Then

$$
d\theta = \frac{2\alpha\cos\phi}{\sqrt{1 - \alpha^2\sin^2\phi}}\,d\phi,
\qquad
\theta: 0\to\theta_0 \;\Longleftrightarrow\; \phi: 0\to\frac{\pi}{2}.
$$

The period is expressed using the complete elliptic integral of the first kind:

$$
T = 4\sqrt{\frac{L}{g}}
\int_0^{\pi/2}\frac{d\phi}{\sqrt{1 - \alpha^2\sin^2\phi}}.
$$

---

## Series Expansion

Expand the integrand with $u = \alpha^2\sin^2\phi$:

$$
\frac{1}{\sqrt{1-u}}
= 1 + \frac{1}{2}u + \frac{3}{8}u^2 + \frac{5}{16}u^3 + \cdots.
$$

Therefore,

$$
\frac{1}{\sqrt{1 - \alpha^2\sin^2\phi}}
= 1 + \frac{1}{2}\alpha^2\sin^2\phi
+ \frac{3}{8}\alpha^4\sin^4\phi
+ \frac{5}{16}\alpha^6\sin^6\phi + \cdots.
$$

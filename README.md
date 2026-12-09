Este controlador DeePC esta creado en MATLAB, probado con un modelo de motor DC, sistema SISO. 
DeePC Robusto con variables lambda_g y sigma_y (Holgura) tiene un enfoque Incremental y usa 
variables instrumentales para eliminar el ruido de los datos y el sesgo.

La teoría Matemática se ha referenciado mayormente de:

Coulson, J., Lygeros, J., & Dörfler, F. (2019) egularized and Distributionally Robust
Data-Enabled Predictive Control. Proceedings of the IEEE Conference on Decision
and Control, 2019-Decem, 2696-2701. https : / / doi . org / 10 . 1109 / CDC40024 . 2019 .
9028943

Dinkla, R., Oomen, T., Mulders, S. P., & van Wingerden, J. W. (2026). Closed-loop data-
enabled predictive control and its equivalence with closed-loop subspace predictive
control. Automatica, 183. https://doi.org/10.1016/j.automatica.2025.112556

Me he inspirado en la estructura de simulacion de https://github.com/iamKaiZhang/DeePC
y Sohrab Rezaei, Ali Khaki-Sedigh, Data-Enabled Predictive Control (DeePC) 
https://github.com/Sohrab-rz/Comparative-Analysis-of-Data-Driven-Predictive-Control-Strategies


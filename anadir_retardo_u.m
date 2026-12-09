function [Aa, Ba, Ca, Da] = anadir_retardo_u(A, B, C, D, nk)
    
    if nk == 0
        Aa = A;
        Ba = B;
        Ca = C;
        Da = D;
        return;
    end
    
    % Dimensiones originales
    nx = size(A, 1);      % Número de estados originales
    nu = size(B, 2);      % Número de entradas
    ny = size(C, 1);      % Número de salidas
    
    % Dimensiones expandidas
    n_total = nx + nk;    % Estados originales + estados de retardo
    
    % ========== MATRIZ A EXPANDIDA ==========
    Aa = zeros(n_total, n_total);
    
    % Bloque original (dinámica de los estados originales)
    Aa(1:nx, 1:nx) = A;
    
    Aa(1:nx, end-nu+1:nx+nk) = B;  % B conectado al primer retardo
    
    % Shift register para los retardos
    % u(t-1) -> u(t-2) -> u(t-3) -> ... -> u(t-nk)
    Id = eye(nk-1);
    Aa(nx+2:end, nx+1:end-1) = Id;
        
    % ========== MATRIZ B EXPANDIDA ==========
    Ba = zeros(n_total, nu);
    % La entrada u(t) va al siguiente luego de B
    Ba(nx + 1, end-nu+1:end) = eye(nu);  
    
    % ========== MATRIZ C EXPANDIDA ==========
    Ca = zeros(ny, n_total);
    Ca(1:ny, 1:nx) = C;  %  estados originales 
    
    % ========== MATRIZ D EXPANDIDA ==========
    Da = zeros(ny, nu);  % D = 0 
end

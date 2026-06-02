% week 1

h_s = [3.5,7.5,11.25,12.6,19.1,21.4,28.6,35.2,42.4]
data=readtable('Book2.xlsx')
d = table2array(data)
mean_d = mean(d,2)

d_squared = mean_d .^ 2
sd_D = std(d_squared)./sqrt(10)
figure(1)
set(gca,'Xscale','lin','Yscale','lin');
x_min = 0;
x_max = 55;
ylim([0 1200])
Nx = 100;
x = linspace(x_min, x_max, Nx);
y_majority = 25.5*x;
y_top = 27*x;
y_bottom = 24.5*x;
errorbar(h_s, d_squared, sd_D ,'.', 'Color', '#0072BD')


hold on
plot(x, y_majority, '-k', 'Color', '#D95319')
plot(x, y_top, '-k', 'Color', '#EDB120')
plot(x, y_bottom, '-k', 'Color', '#7E2F8E')
hold off
xlabel("h_s [cm]")
ylabel("D^2 [cm^2]")

%week 2&3


data=readtable('Book1.xlsx')
d = table2array(data)/100
mean_d = mean(d)
d_2 = d.^2
m_d_2 = mean(d_2)
r_b = 0.00765
h_b =[0.2,0.8,2.4,4,6.25,7.8,9,11.2,12.8]/100
h_b = h_b + r_b

h_s = 0.235
g = 9.8
mass = 0.01662

r_o = 0.00652

delta_r_o = 0.000005
delta_r_b = 0.000005
delta_mass = 0.00001
delta_hs = 0.0005
delta_d_2 = std(m_d_2)/sqrt(5)
delta_hb = 0.0005

e_k_cm = mean_d.^2.*((g*mass)./(4*h_s))
u = mass*g*h_b
e_rot = e_k_cm.*(2/5).*(r_b/r_o)^2
e_loss = u - e_rot - e_k_cm
ratio_cm = e_k_cm./u
ratio_rot = e_rot./u
ratio_loss = e_loss./u

%
dE_k_cm_dD = (mean_d .* mass * g) / (2 * h_s)
dE_k_cm_dm = (m_d_2 * g) / (4 * h_s)
dE_k_cm_dhs = -1*(m_d_2 * mass * g) / (4 * h_s.^2)
dE_k_rot_dr_b = (4/5) * (r_b / r_o) * e_k_cm / r_o
dE_k_rot_dr_o = -(4/5) * (r_b^2 / r_o^3) * e_k_cm
dE_k_rot_dE_k_cm = (2/5) * (r_b / r_o)^2
df_dU = 1 ./ e_k_cm
df_dE_k_cm = -u ./ e_k_cm.^2 
dp_dU = -e_rot./u.^(-2)
dp_dE_k_rot = 1./u
dy_dU = -e_loss./u.^(-2)
dy_dE_los = 1./u

delta_ek_cm = sqrt(((dE_k_cm_dD.*delta_d_2).^2)+((dE_k_cm_dm.*delta_mass).^2)+((dE_k_cm_dhs.*delta_hs).^2))
delta_u =sqrt(((g*mass.*delta_hb).^2)+((g*h_s*delta_mass).^2))
delta_erot = sqrt(((dE_k_rot_dr_b.*delta_r_b).^2) +((dE_k_rot_dr_o.*delta_r_o).^2) + ((dE_k_rot_dE_k_cm.*delta_ek_cm).^2))
delta_eloss = sqrt((delta_u.^2)+(delta_erot.^2)+(delta_ek_cm.^2))
delta_ratio_cm  = sqrt(((df_dU.*delta_u).^2)+((df_dE_k_cm.*delta_ek_cm).^2))
delta_ratio_rot = sqrt(((dp_dU.*delta_u).^2)+((dp_dE_k_rot.*delta_erot).^2))
delta_ratio_loss =sqrt(((dy_dU.*delta_u).^2)+((dy_dE_los.*delta_eloss).^2))

N = length(h_b)
mean_delta_ratio_cm = mean(delta_ratio_cm) / sqrt(N)
mean_delta_ratio_rot = mean(delta_ratio_rot) / sqrt(N)
mean_delta_ratio_loss = mean(delta_ratio_loss) / sqrt(N)
delta_mean_allratio = sqrt(mean_delta_ratio_cm.^2 + mean_delta_ratio_rot.^2 + mean_delta_ratio_loss.^2)


figure
errorbar(h_b,e_k_cm,delta_ek_cm, 'o', 'LineWidth', 0.5, 'MarkerSize', 3, 'Color', 'b')
hold on
plot(x,  0.082699*x-5.854e-05, '-k', 'Color', '#D95319')
plot(x, 0.066089*x+ 0.00020995, '-k', 'Color', '#EDB120')
hold off
ylim([0 0.012])
grid on
xlabel('h_{b} [m]')
ylabel('E_{k}^{cm} [Joules]')

figure
errorbar(h_b,e_rot,delta_erot, 'o', 'LineWidth', 0.5, 'MarkerSize', 3, 'Color', 'b')
grid on
xlabel('h_{b} [m]')
ylabel('E_{rot} [Joules]')

figure
errorbar(h_b,e_loss,delta_eloss, 'o', 'LineWidth', 0.5, 'MarkerSize', 3, 'Color', 'b')
grid on
xlabel('h_{b} [m]')
ylabel('E_{loss} [Joules]')

figure
errorbar(u,ratio_cm,delta_ek_cm, 'o', 'LineWidth', 0.5, 'MarkerSize', 3, 'Color', 'b')
grid on
xlabel('U  [Joules]')
ylabel('E_{k}^{cm}/U (ratio)')

figure
errorbar(u,ratio_rot,delta_ratio_rot, 'o', 'LineWidth', 0.5, 'MarkerSize', 3, 'Color', 'b')
grid on
xlabel('U  [Joules]')
ylabel('E_{rot}/U (ratio)')

figure
errorbar(u,ratio_loss,delta_ratio_loss ,'o', 'LineWidth', 0.5, 'MarkerSize', 3, 'Color', 'b')
grid on
xlabel('U  [Joules]')
ylabel('E_{loss}/U (ratio)')


%week 3

format long
g = 9.8;
m = 16.68 / 1000;
r_b = 0.00752;
data=readtable('session-03.xlsx', 'Sheet', 'DataForMatlab', 'VariableNamingRule','preserve');
marble_peaks = (data{:,1:5} ./ 100);
U_at_peaks = marble_peaks .* (m*g);
U_start = marble_peaks(:,1) .* (m*g);
E_loss_devided_by_U_matrix = (U_at_peaks(:,1:4) - U_at_peaks(:,2:5)) ./U_at_peaks(:,1:4);
E_loss_devided_by_U_vector = reshape(E_loss_devided_by_U_matrix.',1,[]);
U_vector = reshape(U_at_peaks(:,1:4).',1,[]);
delta_U = 0.005 * m * g;
figure
errorbar(U_vector, E_loss_devided_by_U_vector,delta_U,delta_U,delta_U,delta_U,'.');
xlabel("U [Joules]")
ylabel("E_{loss}/U (ratio)")
set(gca,'Xscale','lin','Yscale','lin')

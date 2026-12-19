<div align="center">

[![GitHub release (latest by date)](https://img.shields.io/github/v/release/alexandrecleite/snr?style=for-the-badge&color=blue)](https://github.com/alexandrecleite/snr/releases/latest)
[![GitHub all releases](https://img.shields.io/github/downloads/alexandrecleite/snr/total?style=for-the-badge&color=brightgreen)](https://github.com/alexandrecleite/snr/releases)
![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20Android%20(Termux)-3DDC84?style=for-the-badge&logo=linux&logoColor=white)
![Shell Script](https://img.shields.io/badge/Language-Bash%20%2F%20Shell-blueviolet?style=for-the-badge&logo=gnubash&logoColor=white)
![Root Required](https://img.shields.io/badge/Root-Optional%20(Android)-orange?style=for-the-badge&logo=magisk&logoColor=white)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue?style=for-the-badge)](https://github.com/alexandrecleite/snr/blob/main/LICENSE)

</div>

<h1 align="center">Script SNR</h1>

<br><br>
<p align="center">
  <img width="432" height="290" alt="script_SNR_tela" src="https://github.com/user-attachments/assets/9bae96d1-a373-433b-bd20-11c27aa2b535" />
</p>

## 🇺🇸 English

### The Script:
Script to monitor the SNR of a Wi-Fi connection.  
This script requires root privileges and also depends on the **iw** package (install it if it is not already installed).  
If you have a rooted smartphone, you can use the Termux version on your device (as long as your phone's driver supports reporting the noise level through the `iw` utility).  
<br>
Adjust your network interface and refresh interval in the variables:  
**INTERFACE="<your_network_interface>"** and  
**INTERVALO="<refresh_rate_in_seconds>"**

### What is SNR, anyway?
SNR (Signal-to-Noise Ratio) is a measurement in decibels (dB) that indicates how much your Wi-Fi signal stands out from surrounding interference.

### Where does the acronym come from?
Origin: It stands for **Signal-to-Noise Ratio**.

### How is it calculated?
It is the difference between the router's useful signal strength and the ambient "noise" level (other Wi-Fi networks, microwaves, Bluetooth devices, etc.).  
For example, if the signal is at -55 dBm and the noise is at -95 dBm, your SNR is 40 dB.

### What is it for?
SNR determines the real quality and stability of your connection, making it much more accurate than just looking at the signal "bars" on your phone or laptop. Even if you are close to the router (strong signal), high interference (high noise) will result in a low SNR, causing slow speeds or frequent drops.  
<br>

### Value table and meaning of each range:

| SNR Value | Connection Quality | What to expect in practice |
| :--- | :--- | :--- |
| Above 40 dB | Excellent | Maximum speed, ideal for online gaming and 4K video streaming. |
| 25 dB to 40 dB | Very Good | Great for video calls, remote work, and smooth streaming. |
| 15 dB to 25 dB | Fair / Low | Works for basic browsing, but may feel slow or unstable. |
| Below 15 dB | Poor | Frequent connection drops and difficulty loading pages. |

---

## 🇧🇷 Português

### O script:
Script para ver o SNR de uma conexão Wi-Fi.  
Esse script requer root e também depende do pacote **iw** (instale caso não esteja instalado).  
Se tiver um celular rooteado, pode usar a versão para o Termux que funciona no celular (desde que o celular consiga mostrar o nível de ruído através do utilitário `iw`).  
<br>
Ajuste sua interface de rede e tempo de atualização nas variáveis:  
**INTERFACE="<sua_interface_de_rede>"** e  
**INTERVALO="<taxa_de_atualização_em_segundos>"**

### Mas afinal, o que é o SNR?
O SNR (Signal-to-Noise Ratio, ou Relação Sinal-Ruído) é uma medida em decibéis (dB) que indica o quanto o sinal da sua rede Wi-Fi se destaca em relação às interferências ao redor.

### De onde vem a sigla?
Origem: Vem do inglês **Signal-to-Noise Ratio** (Relação Sinal-Ruído).

### Como é calculada:
É a diferença entre a potência do sinal útil do roteador e o nível de "ruído" do ambiente (outras redes Wi-Fi, micro-ondas, dispositivos Bluetooth, etc.).  
Por exemplo, se o sinal está em -55 dBm e o ruído em -95 dBm, o seu SNR é de 40 dB.

### Para que serve?
O SNR serve para determinar a qualidade real e a estabilidade da sua conexão, sendo mais preciso do que apenas olhar para as "barrinhas" de sinal do celular ou notebook. Mesmo que você esteja perto do roteador (sinal forte), se houver muita interferência (ruído alto), o SNR será baixo e a internet ficará lenta ou caindo.  
<br>

### Tabela de valores e significado de cada faixa de valor:

| Valor do SNR | Qualidade da Conexão | O que esperar na prática |
| :--- | :--- | :--- |
| Acima de 40 dB | Excelente | Velocidade máxima, ideal para jogos online e vídeos em 4K. |
| 25 dB a 40 dB | Muito Boa | Ótima para chamadas de vídeo, trabalho e streaming sem travar. |
| 15 dB a 25 dB | Razoável / Baixa | Funciona para navegar, mas pode ficar lenta ou instável. |
| Abaixo de 15 dB | Ruim | Quedas frequentes e dificuldade para carregar páginas. |

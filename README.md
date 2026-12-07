<h1 align="center">Script SNR</h1>

<BR><BR>
<p align=center>
  <img width="432" height="290" alt="script_SNR_tela" src="https://github.com/user-attachments/assets/22b474f3-e3ed-4915-88bf-3cbd0803fb64" />
</p>

## O script:
Script para ver o SNR de uma conexão wifi.   
Esse script requer root e também depende do pacote **iw**. (instale caso não esteja instalado).   
Se tiver um celular rooteado, pode usar a versão para o Termux que funciona no celular. (desde que o celular consiga mostrar o nível de ruído através do utilitário iw) 
<BR><BR>
Ajuste sua interface de red<h1 align="center">Script SNR</h1>

<BR><BR>
<p align=center>
  <img width="432" height="290" alt="script_SNR_tela" src="https://github.com/user-attachments/assets/a5e1845f-25f2-4811-b411-6f7bd78fd009" />
</p>

## O script:
Script para ver o SNR de uma conexão wifi.   
Esse script requer root e também depende do pacote **iw**. (instale caso não esteja instalado).   
Se tiver um celular rooteado, pode usar a versão para o Termux que funciona no celular. (desde que o celular consiga mostrar o nível de ruído através do utilitário iw) 
<BR><BR>
Ajuste sua interface de rede e tempo de atualização nas variáveis:   
**INTERFACE="<sua_interface_de_rede>"** e   
**INTERVALO="<taxa_de_atualização_em_segundos>"**

## Mas afinal, o que é o SNR?   

O SNR (Signal-to-Noise Ratio, ou Relação Sinal-Ruído) é uma medida em decibéis (dB) que indica o quanto o sinal da sua rede Wi-Fi se destaca em relação às interferências ao redor.   

## De onde vem a sigla?

Origem: Vem do inglês Signal-to-Noise Ratio (Relação Sinal-Ruído).   

## Como é calculada:   
É a diferença entre a potência do sinal útil do roteador e o nível de "ruído" do ambiente (outras redes Wi-Fi, micro-ondas, dispositivos Bluetooth, etc.).   
Por exemplo, se o sinal está em -55 dBm e o ruído em -95 dBm, o seu SNR é de 40 dB.   

## Para que serve?   
O SNR serve para determinar a qualidade real e a estabilidade da sua conexão, sendo mais preciso do que apenas olhar para as "barrinhas" de sinal do celular ou notebook. Mesmo que você esteja perto do roteador (sinal forte), se houver muita interferência (ruído alto), o SNR será baixo e a internet ficará lenta ou caindo.   
<BR><BR>

## Tabela de valores e significado de cada faixa de valor:

| Valor do SNR | Qualidade da Conexão | O que esperar na prática |
| :--- | :--- | :--- |
| Acima de 40 dB | Excelente | Velocidade máxima, ideal para jogos online e vídeos em 4K. |
| 25 dB a 40 dB | Muito Boa | Ótima para chamadas de vídeo, trabalho e streaming sem travar. |
| 15 dB a 25 dB | Razoável / Baixa | Funciona para navegar, mas pode ficar lenta ou instável. |
| Abaixo de 15 dB | Ruim | Quedas frequentes e dificuldade para carregar páginas. |
e e tempo de atualização nas variáveis:   
**INTERFACE="<sua_interface_de_rede>"** e   
**INTERVALO="<taxa_de_atualização_em_segundos>"**

## Mas afinal, o que é o SNR?   

O SNR (Signal-to-Noise Ratio, ou Relação Sinal-Ruído) é uma medida em decibéis (dB) que indica o quanto o sinal da sua rede Wi-Fi se destaca em relação às interferências ao redor.   

## De onde vem a sigla?

Origem: Vem do inglês Signal-to-Noise Ratio (Relação Sinal-Ruído).   

## Como é calculada:   
É a diferença entre a potência do sinal útil do roteador e o nível de "ruído" do ambiente (outras redes Wi-Fi, micro-ondas, dispositivos Bluetooth, etc.).   
Por exemplo, se o sinal está em -55 dBm e o ruído em -95 dBm, o seu SNR é de 40 dB.   

## Para que serve?   
O SNR serve para determinar a qualidade real e a estabilidade da sua conexão, sendo mais preciso do que apenas olhar para as "barrinhas" de sinal do celular ou notebook. Mesmo que você esteja perto do roteador (sinal forte), se houver muita interferência (ruído alto), o SNR será baixo e a internet ficará lenta ou caindo.   
<BR><BR>

## Tabela de valores e significado de cada faixa de valor:

| Valor do SNR | Qualidade da Conexão | O que esperar na prática |
| :--- | :--- | :--- |
| Acima de 40 dB | Excelente | Velocidade máxima, ideal para jogos online e vídeos em 4K. |
| 25 dB a 40 dB | Muito Boa | Ótima para chamadas de vídeo, trabalho e streaming sem travar. |
| 15 dB a 25 dB | Razoável / Baixa | Funciona para navegar, mas pode ficar lenta ou instável. |
| Abaixo de 15 dB | Ruim | Quedas frequentes e dificuldade para carregar páginas. |

#!/data/data/com.termux/files/usr/bin/bash
# by Alexandre C. Leite
# pu2tki@gmail.com - 07/12/2026 
# Script para mostrar o SNR de uma conexão Wifi
# Depende de root e do pacote iw (do repositorio root do termux)


INTERFACE="wlan0"
INTERVALO=5 # Tempo de atualização em segundos

# Códigos de cores ANSI
VERDE='\033[1;32m'
CIANO='\033[1;36m'
AMARELO='\033[1;33m'
VERMELHO='\033[1;31m'
NEGRITO='\033[1m'
RESET='\033[0m'

# Verifica se tem acesso root
if [ "$(id -u)" -ne 0 ]; then
    echo -e "${VERMELHO}Erro: Execute como root (use 'sudo' ou 'tsudo').${RESET}"
    exit 1
fi

# Permite sair de forma limpa ao apertar Ctrl+C
trap "echo -e '\n${AMARELO}Monitoramento encerrado.${RESET}'; exit 0" SIGINT SIGTERM

while true; do
    LINK_INFO=$(iw dev "$INTERFACE" link)
    SURVEY_INFO=$(iw dev "$INTERFACE" survey dump | grep -A 5 "in use")

    SSID=$(echo "$LINK_INFO" | grep -i "SSID:" | cut -d ':' -f 2- | xargs)
    SIGNAL=$(echo "$LINK_INFO" | grep -i "signal:" | awk '{print $2}')
    NOISE=$(echo "$SURVEY_INFO" | grep -i "noise:" | awk '{print $2}' | head -n 1)
    FREQ=$(echo "$SURVEY_INFO" | grep "in use" | awk '{print $2}')
    TX_RATE=$(echo "$LINK_INFO" | grep -i "tx bitrate:" | awk '{print $3, $4}')
    RX_RATE=$(echo "$LINK_INFO" | grep -i "rx bitrate:" | awk '{print $3, $4}')

    clear
    echo -e "${CIANO}==============================================${RESET}"
    echo -e "${NEGRITO}       MONITOR DE SNR WI-FI ($INTERFACE)      ${RESET}"
    echo -e "${CIANO}==============================================${RESET}"

    if [ -z "$SIGNAL" ]; then
        echo -e "Status       : ${VERMELHO}Desconectado${RESET}"
        echo "Aguardando conexão Wi-Fi..."
    else
        [ -z "$SSID" ] && SSID="Rede Oculta / Desconhecida"

        echo -e "Rede (SSID)  : ${NEGRITO}$SSID${RESET}"
        echo -e "Frequência   : ${FREQ:-N/A} MHz"
        echo -e "Velocidade   : Tx ${CIANO}${TX_RATE:-N/A}${RESET} | Rx ${CIANO}${RX_RATE:-N/A}${RESET}"
        echo "----------------------------------------------"
        echo -e "Sinal (RSSI) : ${SIGNAL} dBm"

        if [ -z "$NOISE" ]; then
            echo -e "Ruído (Noise): ${AMARELO}Não reportado neste ciclo${RESET}"
            echo -e "SNR Real     : N/A"
        else
            SNR=$(awk "BEGIN {print $SIGNAL - $NOISE}")
            SNR_INT=${SNR%.*}

            echo -e "Ruído (Noise): ${NOISE} dBm"
            echo "=============================================="
            echo -e ">>>  ${AMARELO}SNR REAL: ${SNR} dB${RESET}  <<<"
            echo "=============================================="

            # Define a cor e o texto da qualidade com base no SNR
            if [ "$SNR_INT" -ge 40 ]; then
                COR=$VERDE
                QUALIDADE="EXCELENTE"
            elif [ "$SNR_INT" -ge 25 ]; then
                COR=$CIANO
                QUALIDADE="MUITO BOA"
            elif [ "$SNR_INT" -ge 15 ]; then
                COR=$AMARELO
                QUALIDADE="ACEITÁVEL"
            else
                COR=$VERMELHO
                QUALIDADE="RUIM (Alta interferência / Sinal fraco)"
            fi

            echo -e "Qualidade    : ${COR}${QUALIDADE}${RESET}"
        fi
    fi

    echo -e "${CIANO}==============================================${RESET}"
    echo -e "Atualizando a cada ${INTERVALO}s... (Ctrl+C para sair)"

    sleep "$INTERVALO"
done


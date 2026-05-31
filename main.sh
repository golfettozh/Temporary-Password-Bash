#!/bin/bash
# Exercício Personalizado: “Gerenciador de Senhas Temporárias”

menu() {
  echo "======================================"
  echo "1 - Gerar senha para novo usuário"
  echo "2 - Retornar senha e usuário"
  echo "3 - Remover usuário/linha"
  echo "4 - Listar todos os usuários"
  echo "5 - Salvar & Sair"
  echo "======================================"
}

gerar_senhas() {
  read -p "Digite o nome para gerar a senha: " nome
  
  if grep -q "^$nome:" "$2"; then
    echo "Erro: O usuário '$nome' já existe no arquivo!"
    return
  fi

  SENHA=$(tr -dc 'a-zA-Z0-9' < /dev/urandom | head -c "$1")
  
  if [ ${#SENHA} -ge "$1" ]; then
    echo "$nome:$SENHA" >> "$2" # $2 -> Nome do arquivo
    echo "Senha criada com sucesso para o usuário '$nome'!!"
  fi
}

procurar_senha() {
  read -p "Digite o nome para procurar: " nome
  if grep -q "^$nome:" "$1"; then # ^ garante que busca o início da linha
    echo "O nome '$nome' existe no arquivo."
    grep "^$nome:" "$1"
  else
    echo "O nome '$nome' não existe no arquivo."
  fi
}

remover_usuario() {
  read -p "Digite o nome para deletar: " nome
  if grep -q "^$nome:" "$1"; then
    echo "Removendo linha..."
    sed -i "/^$nome:/d" "$1" # $1 -> Nome do arquivo
    echo "Usuário removido com sucesso!"
  else
    echo "Usuário '$nome' não encontrado para remoção."
  fi
}

listar_todos() {
  cat $1
}

salvar_sair() {
  echo -n "Salvando alterações"
  sleep 0.5
  echo -n "."
  sleep 0.5
  echo -n "."
  sleep 0.5
  echo "."
  
  echo "Fechando o sistema..."
  sleep 1 # Aguarda 1 segundo completo com a mensagem na tela
  
  exit 0
}

ARQUIVO_SENHAS="senhas.txt"

# ------------------Verificações Iniciais------------------
if [ ! -f "$ARQUIVO_SENHAS" ]; then
  echo "Criando novo arquivo: $ARQUIVO_SENHAS"
  touch "$ARQUIVO_SENHAS"
fi
# ---------------Fim das Verificações----------------------

while true; do
  clear
  menu
  read -p "Escolha sua opção: " opcao

  case "$opcao" in
    1)
      gerar_senhas 8 "$ARQUIVO_SENHAS"
      ;;
    2)
      procurar_senha "$ARQUIVO_SENHAS"
      ;;
    3)
      remover_usuario "$ARQUIVO_SENHAS"
      ;;
    4)
      listar_todos $ARQUIVO_SENHAS
      ;;
    5)
      salvar_sair
      ;;
    *)
      echo "Opção inválida: '$opcao' essa opção não existe."
      ;;
  esac
  
  echo ""
  read -p "Pressione [Enter] para continuar..." linha_vazia
done

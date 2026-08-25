# Leitor Biométrico Nitgen HamsterDX no PDV (Ubuntu 22.04)

Este pacote foi testado em um PDV baixado do FTP oficial da Zanthus:  
`InstaladorPDV-2.U2204.680.1.13-64.iso`

O aparelho utilizado foi o **NITGEN FDU06**, identificado como `idVendor:idProduct 0a86:0100`.  
No arquivo de regras *udev* constam os modelos: `0a86:0600`, `0a86:0602` e `0a86:0100`.

---

## 🔍 Identificação do dispositivo USB

Para listar dispositivos conectados:  
```bash
lsusb
```

Exemplo de saída:
```
Bus 001 Device 004: ID 0a86:0100 NITGen Co., Ltd NITGEN FDU06
Bus 001 Device 002: ID 8087:0024 Intel Corp. Integrated Rate Matching Hub
Bus 002 Device 003: ID 413c:2107 Dell Computer Corp. KB212-B Quiet Key Keyboard
```

Para informações detalhadas:  
```bash
lsusb -v -d 0a86:0100
```

Filtrar apenas linhas relevantes:  
```bash
lsusb -v -d 05e3:0610 | grep -E 'idVendor|idProduct|bcdDevice'
```
Exemplo de saida:
```bash
  idVendor           0x0a86 NITGen Co., Ltd
  idProduct          0x0100
  bcdDevice           41.00
```
**Observação:**  
O pacote offline para instalação do Hamster DX (modelo HFDU06) é homologado apenas para firmware `bcdDevice: 41.00`.  
Consulte o documento *GCPR0002 – Periféricos homologados.pdf* para mais detalhes.

---

## ⚙️ Instalação do driver

1. Criar diretório:  
   ```bash
   mkdir -p /opt/nitgen
   ```
2. Copiar o conteúdo do pacote para `/opt/nitgen`.  
3. Acessar o diretório:  
   ```bash
   cd /opt/nitgen
   ```
4. Dar permissão de execução ao script:  
   ```bash
   chmod +x patch-BIOH_OFFLINE.sh
   ```
5. Executar o script:  
   ```bash
   ./patch-BIOH_OFFLINE.sh
   ```
6. Desconectar e reconectar o leitor biométrico.  
7. Reiniciar o PDV.

---

## 🖐️ Funções do PDV

Após reiniciar, utilize as funções abaixo para configurar e operar o leitor:

- **12950** → Altera tipo de SDK (usar valor `3` para HamsterDX)  
- **12901** → Ativa o leitor biométrico  
- **12977** → Testa o leitor biométrico  
- **12910** → Cadastra biometria de funcionários  
- **12902** → Desativa o leitor biométrico  

**Explicação rápida:**
1. Configure o tipo do leitor com a função **12950** (valor `3`).  
2. Ative o leitor com **12901**.  
3. Teste o funcionamento com **12977**.  
4. Cadastre novas biometrias com **12910**.  
5. Caso precise desativar, utilize **12902**.  


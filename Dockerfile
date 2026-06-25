# Servidor de conversao Office -> PDF (LibreOffice) para o Sintase PDF.
# Gera PDFs com TEXTO SELECIONAVEL e alta fidelidade.
FROM gotenberg/gotenberg:8

# Desabilita as rotas do Chromium (remove o risco de SSRF via conversao de URL),
# mantendo apenas a rota do LibreOffice. Amplia o timeout para arquivos grandes.
CMD ["gotenberg", "--chromium-disable-routes=true", "--api-port=3000", "--api-timeout=120s"]

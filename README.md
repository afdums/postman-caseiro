# Postman Caseiro

Cliente REST leve, inspirado no Postman, em **um único arquivo HTML**. Não precisa de instalação, dependências, build nem servidor: basta o Chrome.

Feito para testar APIs no dia a dia sem a complexidade de uma ferramenta completa: você informa a URL, o verbo, os params, os headers, a autenticação e um body JSON, e vê a resposta.

## Como usar

1. Baixe ou clone o repositório.
2. Dê dois cliques em **`executar.bat`**.
3. O Chrome abre o `postman-caseiro.html` numa janela própria, pronto para uso.

> **Por que o `.bat`?** Leia a seção [CORS](#cors-e-o-executarbat) abaixo.

## Funcionalidades

| Recurso | Detalhes |
|---|---|
| **Verbos** | GET, POST, PUT, PATCH, DELETE, HEAD, OPTIONS |
| **Params** | Tabela chave/valor sincronizada com a URL nos dois sentidos; cada linha pode ser ligada ou desligada |
| **Headers** | Chave/valor livre; os informados prevalecem sobre os gerados pela autenticação |
| **Autenticação** | Nenhuma, Basic, Bearer (prefixo configurável), API Key (header ou query), OAuth 2.0 Client Credentials (com botão "Obter token") |
| **Body** | JSON com validação em tempo real e botão Formatar; `Content-Type: application/json` é enviado automaticamente |
| **Variáveis** | `{{nome}}` em qualquer campo, e a URL resolvida aparece abaixo da barra |
| **Variáveis dinâmicas** | `{{$guid}}`, `{{$timestamp}}`, `{{$isoTimestamp}}`, `{{$randomInt}}` |
| **Coleção** | Salve requisições com nome; filtro na barra lateral |
| **Histórico** | As últimas 50 requisições enviadas, com status e tempo |
| **Resposta** | Status, tempo, tamanho; abas para JSON formatado e colorido, texto bruto e headers |
| **cURL** | Gera o comando equivalente em formato bash ou Windows CMD |
| **Importar / Exportar** | Formato JSON próprio; importa também collections do **Postman v2.x** |
| **Cancelar** | O botão Enviar vira Cancelar enquanto a requisição está em andamento |

### Atalhos

| Tecla | Ação |
|---|---|
| `Ctrl + Enter` | Enviar requisição |
| `Ctrl + S` | Salvar na coleção |
| `Tab` (no body) | Indentar |
| `Esc` | Fechar a janela de variáveis |

## Variáveis

Clique em **Variáveis** no topo e cadastre, por exemplo:

| Nome | Valor |
|---|---|
| `baseUrl` | `https://api.exemplo.com/v1` |
| `token` | `eyJhbGciOi...` |

Depois use-as em qualquer campo:

```
URL:     {{baseUrl}}/clientes?id={{$randomInt}}
Header:  X-Request-Id: {{$guid}}
Auth:    Bearer {{token}}
Body:    { "criadoEm": "{{$isoTimestamp}}" }
```

Variáveis não definidas aparecem destacadas na resposta como "Não resolvidas".

## CORS e o `executar.bat`

Navegadores bloqueiam chamadas feitas por JavaScript para outro domínio quando a API não devolve o header `Access-Control-Allow-Origin` (política de **CORS**). Além disso, headers como `Authorization` fazem o navegador enviar antes uma requisição `OPTIONS` (*preflight*), que a maioria das APIs não responde.

Isso **não** se resolve servindo o HTML por um servidor local: quem precisa liberar o acesso é a API de destino.

O `executar.bat` abre o Chrome com:

```
--disable-web-security          desliga a verificação de CORS
--allow-file-access-from-files  permite rodar a página a partir do disco
--user-data-dir=%TEMP%\chrome-sem-cors   perfil isolado (obrigatório para a flag acima)
```

> ⚠️ **Use essa janela do Chrome apenas para testar APIs.** Com a segurança web desligada, não navegue em outros sites nem faça login em serviços por ela.

Se a sua API já libera CORS, também dá para abrir o HTML direto em qualquer navegador.

### Limitações do navegador

Mesmo com a segurança desligada, o navegador não deixa definir alguns headers, como `Cookie`, `Host`, `User-Agent`, `Origin` e `Content-Length`. Se precisar deles, use o botão **cURL** e rode o comando no terminal.

## Onde os dados ficam

Coleção, variáveis, histórico e a requisição em edição ficam no **`localStorage`** do perfil do Chrome aberto pelo `.bat` (`%TEMP%\chrome-sem-cors`).

- Se esse perfil for apagado (por exemplo, numa limpeza do `%TEMP%`), os dados se perdem. **Use Exportar periodicamente** para ter um backup.
- Abrir o HTML por outro navegador ou perfil mostra uma coleção separada. Use Exportar e Importar para levar os dados de um para o outro.
- Nada é enviado a servidores externos: as requisições vão direto do navegador para a API que você informar.

> Senhas, tokens e secrets salvos ficam em texto puro no `localStorage` e no arquivo exportado. Cuidado ao compartilhar exports.

## Importando do Postman

No Postman, exporte a collection em **Collection v2.1** e use **Importar** aqui. São trazidos:

- pastas (viram prefixo no nome: `Pasta / Requisição`)
- método, URL e params
- headers (respeitando os desabilitados)
- body *raw*
- autenticação Basic, Bearer e API Key (inclusive herdada da pasta ou da collection)
- variáveis da collection

Scripts (pre-request e tests), bodies `form-data` e `x-www-form-urlencoded` e environments não são importados.

## Requisitos

- Windows com **Google Chrome** instalado. O `.bat` procura o Chrome em `Program Files`, `Program Files (x86)` e `%LocalAppData%`; se o seu estiver em outro lugar, ajuste o caminho no arquivo.
- Em outros sistemas, rode o Chrome manualmente com as mesmas flags, por exemplo no Linux ou macOS:

  ```bash
  google-chrome --disable-web-security --user-data-dir=/tmp/chrome-sem-cors postman-caseiro.html
  ```

## Estrutura

```
postman-caseiro.html   aplicação completa (HTML + CSS + JS, sem dependências)
executar.bat           abre o Chrome com CORS desabilitado
```

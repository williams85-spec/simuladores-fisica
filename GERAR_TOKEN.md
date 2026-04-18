# 🔑 Como Gerar Token GitHub (5 minutos)

Siga este guia para gerar o token que você vai precisar para o deploy automático.

---

## 📋 Passo a Passo

### 1️⃣ Acesse GitHub Settings
```
1. Abra: https://github.com/settings/tokens
   (ou faça login → canto superior direito → Settings → Developer settings → Tokens)

2. Clique em "Generate new token"
```

### 2️⃣ Configure o Token
```
Token name: simuladores-fisica-deploy

Expiration: 90 days (ou mais, conforme preferir)

Scopes (marque as caixas):
  ✓ repo (acesso completo aos repositórios)
```

### 3️⃣ Gere o Token
```
Clique em "Generate token" (botão verde no final)
```

### 4️⃣ Copie o Token
```
⚠️ IMPORTANTE: Copie o token agora!
   Você só vê UMA VEZ!

   Se perder, delete e crie outro.
```

---

## 🚀 Agora Rode o Script

### Passo 1: Abra o Prompt de Comando
```
Windows:
  1. Pressione: Win + R
  2. Digite: cmd
  3. Pressione: Enter
```

### Passo 2: Navegue até a Pasta
```
Cole no prompt:
  cd C:\Users\99875\Desktop\Mapas Mentais Física

Pressione: Enter
```

### Passo 3: Execute o Script
```
Cole no prompt:
  deploy.bat

Pressione: Enter
```

### Passo 4: Preencha os Dados
```
O script perguntará:

👤 Username do GitHub: [seu-usuario]
🔑 Token do GitHub: [cole o token que você copiou]
📧 Email do GitHub: [seu-email@gmail.com]

Pressione Enter após cada uma
```

### Passo 5: Aguarde
```
O script fará tudo automaticamente:
  ✓ Inicializa repositório
  ✓ Adiciona arquivos
  ✓ Faz commit
  ✓ Conecta ao GitHub
  ✓ Faz push

Tempo estimado: 30-60 segundos
```

### Passo 6: Sucesso!
```
Quando terminar, você verá:

✅ DEPLOY CONCLUÍDO COM SUCESSO!

Seu site está em:
  https://seu-usuario.github.io/simuladores-fisica/
```

---

## ✅ Verificar Repositório

Depois que o script terminar:

1. Acesse: https://github.com/seu-usuario/simuladores-fisica
   (mude seu-usuario pelo seu username)

2. Você verá todos os arquivos lá

3. Aguarde 2-3 minutos

4. Seu site estará em:
   https://seu-usuario.github.io/simuladores-fisica/

---

## ❓ Dúvidas?

### "Onde copio o token?"
Na página onde você gerou, há um botão "Copy". Clique nele.

### "Preciso fazer login?"
Sim, você já tem conta do GitHub. Faça login normalmente.

### "O token expira?"
Sim, depois de 90 dias (ou tempo que você definir). Você pode gerar outro depois.

### "É seguro compartilhar o token?"
NÃO! Só use em scripts confiáveis. Nunca compartilhe com ninguém.

### "Perdi o token!"
Sem problema. Volte à página e delete o token antigo. Gere um novo.

---

## 🚨 Troubleshooting

### "Git não está instalado"
```
1. Baixe em: https://git-scm.com/download/win
2. Instale com as opções padrão
3. Reinicie o computador
4. Rode o script novamente
```

### "Token inválido"
```
1. Verifique se copiou corretamente (sem espaços)
2. Verifique se o token não expirou
3. Crie um novo token
4. Rode o script novamente
```

### "Repositório não existe"
```
O repositório será criado automaticamente na primeira vez.
Se o script pedir para criar, deixe ele criar.
```

### "Erro na senha/autenticação"
```
1. Delete o token antigo
2. Crie um novo token
3. Certifique-se de copiar exatamente
4. Rode o script novamente
```

---

## 🎉 Pronto!

Depois que o script terminar com sucesso:

1. Seu repositório está criado
2. Todos os arquivos estão lá
3. GitHub Pages está ativado automaticamente
4. Seu site está ao vivo!

**Tempo total: ~15 minutos**

---

## 📚 Próximas Vezes

Quando quiser atualizar seu site:

1. Edite os arquivos .html localmente
2. Rode o script novamente
3. Tudo será atualizado automaticamente no GitHub

Simples assim! 🚀

---

**Boa sorte!** ✨

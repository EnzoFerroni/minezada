<div align="center">

<img src="docs/banner.png" alt="Minezada: Minecraft com mods!" width="840">

<a href="https://github.com/EnzoFerroni/minezada/blob/status/status.json"><img src="https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FEnzoFerroni%2Fminezada%2Fstatus%2Fstatus.json&cacheSeconds=60&style=for-the-badge" alt="Servidor ligado ou desligado"></a> <a href="https://enzoferroni.github.io/minezada/"><img src="https://img.shields.io/badge/p%C3%A1gina-mapa%20e%20ranking-5d9b3a?style=for-the-badge" alt="Página: mapa e ranking"></a> <a href="docs/ajuda.md"><img src="https://img.shields.io/badge/ajuda-teclas%20e%20d%C3%BAvidas-9a6b48?style=for-the-badge" alt="Ajuda: teclas e dúvidas"></a>

</div>

## Como jogar

1. Abra o **PowerShell** (Windows) ou o **Terminal** (Mac).
2. Cole o comando do seu computador e aperte Enter.

   **Windows**

   ```powershell
   irm https://raw.githubusercontent.com/EnzoFerroni/minezada/main/jogar.ps1 | iex
   ```

   **Mac** (ou Linux)

   ```sh
   curl -fsSL https://raw.githubusercontent.com/EnzoFerroni/minezada/main/jogar.sh | bash
   ```

3. Responda as perguntas e aceite criar o atalho.
4. Entre na sua conta Microsoft ou escolha um nick. Mande o seu nick para o host colocar na whitelist.
5. No jogo, clique em **Multijogador** e depois em **Minezada**.

> Nas próximas vezes, abra pelo atalho **Minezada**. Ele atualiza o jogo sozinho.

O computador precisa de **8 GB de RAM** (16 GB é o ideal) e **3 GB livres** no disco.

## Página do servidor

Mapa do mundo, ranking e lista de mods: **[enzoferroni.github.io/minezada](https://enzoferroni.github.io/minezada/)**

## Deu problema?

| Problema | Solução |
|---|---|
| **Erro ao instalar** | Rode o comando de novo. Ele não apaga nada. |
| **"You are not white-listed"** | Mande o seu nick exato para o host. |
| **Pede senha** | Na primeira vez, digite `/register suasenha suasenha`. Depois, `/login suasenha`. |
| **Jogo lento** | **Opções** > **Perfis** > **1 - Minimo**. |
| **O jogo fechou ou é outra coisa** | Rode o comando abaixo e mande para o host o que ele mostrar. |

<details>
<summary><b>Comando para pedir ajuda</b></summary>
<br>

**Windows**

```powershell
irm https://raw.githubusercontent.com/EnzoFerroni/minezada/main/logs.ps1 | iex
```

**Mac** (ou Linux)

```sh
curl -fsSL https://raw.githubusercontent.com/EnzoFerroni/minezada/main/logs.sh | bash
```

</details>

---

<div align="center">
<sub><a href="docs/esquemas.md">Esquemas para construir</a> · <a href="docs/hospedar.md">Hospedar</a> · <a href="docs/README.md">Documentação</a> · <a href="https://github.com/EnzoFerroni/minezada/issues/new/choose">Relatar problema</a> · <a href="LICENSE">Licença MIT</a></sub>
</div>

<p align="center">
  <img src="docs/banner.svg" alt="Minezada" width="720">
</p>

<p align="center">
  <a href="https://github.com/EnzoFerroni/minezada/blob/status/status.json"><img src="https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FEnzoFerroni%2Fminezada%2Fstatus%2Fstatus.json&cacheSeconds=60&style=for-the-badge" alt="Servidor"></a>
</p>

Minecraft com cerca de 400 mods, em português, para jogar com os amigos. Um comando instala tudo.

## Como jogar

1. Abra o **PowerShell** (Windows) ou o **Terminal** (Mac).
2. Cole o comando do seu computador e aperte Enter.

Windows:

```powershell
irm https://raw.githubusercontent.com/EnzoFerroni/minezada/main/jogar.ps1 | iex
```

Mac (ou Linux):

```sh
curl -fsSL https://raw.githubusercontent.com/EnzoFerroni/minezada/main/jogar.sh | bash
```

3. Responda as perguntas e aceite criar o atalho.
4. Entre na sua conta. Sem Minecraft original, use o nick que você mandou no grupo.
5. No jogo, clique em **Multijogador** e depois em **Minezada**.

Nas próximas vezes, abra pelo atalho **Minezada**. Ele atualiza o jogo sozinho.

O computador precisa de 8 GB de RAM (16 GB é o ideal) e 3 GB livres no disco.

## Página do servidor

Mapa do mundo, ranking e lista de mods: **[enzoferroni.github.io/minezada](https://enzoferroni.github.io/minezada/)**

## Deu problema?

- **Erro ao instalar:** rode o comando de novo. Ele não apaga nada.
- **"You are not white-listed":** mande o seu nick exato no grupo.
- **Pede senha:** na primeira vez, digite `/register suasenha suasenha`. Depois, `/login suasenha`.
- **Jogo lento:** **Opções** > **Perfis** > **1 - Minimo**.
- **O jogo fechou ou é outra coisa:** rode o comando abaixo e mande no grupo o que ele mostrar.

Windows:

```powershell
irm https://raw.githubusercontent.com/EnzoFerroni/minezada/main/logs.ps1 | iex
```

Mac (ou Linux):

```sh
curl -fsSL https://raw.githubusercontent.com/EnzoFerroni/minezada/main/logs.sh | bash
```

Teclas, desinstalar e outras dúvidas: [Ajuda](docs/ajuda.md).

---

<sub>Ao abrir, o jogo envia as peças do computador ao dono do servidor, sem nick nem nome. [O que vai e como desligar](docs/ajuda.md#dados-enviados).</sub>

<sub>[Hospedar](docs/hospedar.md) · [Documentação](docs/README.md) · [Relatar problema](https://github.com/EnzoFerroni/minezada/issues/new/choose) · [Licença MIT](LICENSE)</sub>

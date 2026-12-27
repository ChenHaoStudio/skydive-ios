# Instalar Skydive en tu iPhone

## Requisitos

- iPhone físico con iOS 27 y Modo de desarrollador activado.
- Mac con Xcode 27 y espacio suficiente para instalarlo.
- Equipo de desarrollo de Apple compatible con **Network Extensions**. La app y su túnel necesitan esa capacidad para firmarse.
- Git, Python 3, XcodeGen, ripgrep y Rust instalado con rustup.

## Configuración

```sh
cp Config/Local.xcconfig.example Config/Local.xcconfig
```

Edita `Config/Local.xcconfig` con tu identificador de app y tu equipo. Git ignora este archivo; no lo publiques.

```xcconfig
PROBE_BUNDLE_ID = com.ejemplo.skydive
PROBE_TEAM = TU_TEAM_ID
```

## Compilar e instalar

1. Abre Xcode una vez, acepta la licencia e instala el soporte para iOS.
2. Conecta el iPhone por cable, desbloquéalo y confía en la Mac.
3. Compila y abre el proyecto:

   ```sh
   bash Scripts/build-macos.sh
   open CellUseDemo.xcodeproj
   ```

4. Elige el esquema **CellUseDemo** y tu iPhone, y pulsa **Product → Run**.

El `.ipa` que genera GitHub Actions no está firmado y no se puede instalar directamente.

## Primer uso

1. Conecta tu cuenta de ChatGPT.
2. Permite Red local y la VPN local. Puede desconectar otra VPN activa.
3. En Skydive, abre **Settings → Phone control → Start pairing** y espera el código.
4. En Ajustes, abre **Privacidad y seguridad → Modo de desarrollador → Skydive** e introduce el código. No lo compartas.

Si falla el inicio de sesión, consulta [Docs/sign-in-issues.md](Docs/sign-in-issues.md).

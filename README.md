# Despliegue automatizado de FTP seguro con Vagrant y Ansible

- **Autor:** José Enrique Castillo Goñi
- **Repositorio:** https://github.com/DonQuicon/ftp-vagrant-ansible

## Objetivo del proyecto

Este proyecto automatiza el despliegue y la configuración de una infraestructura compuesta por tres máquinas virtuales en red privada:

1. **Servidor DNS (`dns.enrique.test` - `192.168.57.5`):** Encargado de la resolución de nombres directa e inversa mediante BIND9.
2. **Nodo controlador (`ansible.enrique.test` - `192.168.57.6`):** Máquina central desde la que se ejecutan los *playbooks* de Ansible para configurar el resto de servidores.
3. **Servidor de negocio (`negocio.enrique.test` - `192.168.57.7`):** Aloja tanto el servidor web (Apache2) como el servidor FTP seguro con soporte TLS (`vsftpd`) y control de acceso por usuarios locales.

## Herramientas utilizadas

- **Git y GitHub:** Control de versiones y gestión de tareas mediante GitHub Projects e Issues.
- **Vagrant:** Creación y aprovisionamiento inicial de la infraestructura como código.
- **VirtualBox:** Hipervisor para ejecutar las máquinas virtuales Debian Bookworm (`debian/bookworm64`).
- **Ansible:** Automatización de la instalación y configuración de los servicios DNS, Web y FTP, incluyendo **Ansible Vault** para cifrar las contraseñas.

## Instrucciones iniciales de uso

### Requisitos previos
- Tener instalados **Git**, **VirtualBox** y **Vagrant** en el equipo anfitrión.

### Puesta en marcha
1. Clonar este repositorio en el equipo local y entrar en su directorio:
   ```bash
   git clone [https://github.com/DonQuicon/ftp-vagrant-ansible.git](https://github.com/DonQuicon/ftp-vagrant-ansible.git)
   cd ftp-vagrant-ansible
vagrant up
vagrant status
vagrant ssh ansible

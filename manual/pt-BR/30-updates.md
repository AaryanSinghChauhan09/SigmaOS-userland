# Atualizações

O SigmaOS e seus pacotes são mantidos atualizados por meio de _Atualização > SigmaOS_ no menu do SigmaOS (`Super + Space`).

O próprio SigmaOS é instalado como pacotes normais do pacman a partir do [Repositório de Pacotes do SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs), então uma atualização instala [a versão mais recente do SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases), executa qualquer migração pendente para deixar seu sistema em sincronia com a versão mais recente e atualiza todos os pacotes do sistema a partir do [Espelho Arch do SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) e da [AUR](https://aur.mirror.sigmaos.org/) (se você tiver instalado algum pacote da AUR).

Quando novas versões são lançadas, um ícone de seta circular aparecerá à direita do seu relógio. Clique nele e o processo de atualização começará.

![update-available](../images/update-available.webp)

### Quatro canais

O SigmaOS é atualizado por quatro canais: stable, RC, edge e dev. As novas instalações começam no canal stable, que acompanha as [versões oficiais](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/), bem como o [espelho Arch stable do SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) que roda um mês atrás da versão mais recente, para que possamos identificar qualquer nova incompatibilidade que exija mudanças de configuração antes que ela cause problemas para as pessoas.

Mas se você quiser ajudar a detectar esses possíveis problemas, pode rodar no canal edge. Isso manterá seus pacotes do SigmaOS acompanhando as compilações de desenvolvimento mais recentes e permite que você atualize para os pacotes Arch mais recentes assim que eles ficarem disponíveis. Você só deve fazer isso se tiver experiência com Linux e souber como recuperar um sistema que apresenta problemas.

Antes de qualquer nova versão principal, faremos a validação final usando o canal RC. Se você tiver interesse em ajudar no polimento final, venha bater um papo em #sigmaos-release-candidates no Discord.

Por fim, há o canal dev, que vincula o SigmaOS diretamente a um checkout git do código-fonte em `~/sigmaos`, combinado com os pacotes edge. Você só deve usar esse canal se for um usuário experiente de Linux, estiver trabalhando diretamente no SigmaOS e estiver disposto a tolerar quebras.

Você pode alternar entre canais usando _Atualização > Canal_ no menu do SigmaOS (ou `sigmaos channel set <stable|rc|edge|dev>` no terminal, com `sigmaos channel current` para ver onde você está).

### Trocando de kernel

O SigmaOS inicializa seu próprio kernel `linux-sigmaos`, mas você pode manter outros instalados ao lado dele, como o kernel `linux` padrão do Arch ou uma compilação experimental que estiver testando. Quando há mais de um, _Atualização > Kernel_ no menu do SigmaOS lista todos eles com uma marca de seleção ao lado daquele que inicializa por padrão. Escolha outro, digite sua senha uma vez, e ele inicializará após a próxima reinicialização. Os outros kernels permanecem no menu de inicialização, então você ainda pode escolher um manualmente se o novo padrão lhe der problemas. No terminal, é `sigmaos kernel` para ver o padrão atual, `sigmaos kernel list` para ver o que está instalado e `sigmaos kernel set <kernel>` para trocar.

### Atualizações de firmware

Seus pacotes não são a única coisa que fica desatualizada. Muitos laptops e periféricos distribuem firmware de BIOS, SSD e dock por meio do Linux Vendor Firmware Service, e _Atualização > Firmware_ no menu do SigmaOS buscará e instalará o que seu hardware tiver esperando. Ele instala o `fwupd` na primeira vez que você o executa. Muitos firmwares só podem ser gravados durante uma reinicialização, então não se surpreenda se pedirem uma.

Quando você precisar mudar uma configuração na própria BIOS, mantenha `Alt` pressionado no menu do sistema (`Super + Escape`) e _Reiniciar_ se transforma em _Reiniciar para a BIOS_, que reinicia direto na configuração do firmware sem precisar acertar a tecla certa na inicialização. No terminal, é `sigmaos system firmware`.

### Aviso sobre atualizações diretas com pacman/yay

Se você já conhece o Arch, pode ficar tentado a simplesmente executar `pacman -Syu` ou `yay -Syu` por conta própria, mas, se fizer isso, perderá o snapshot, as migrações e as atualizações de configuração que o SigmaOS executa junto com os novos pacotes. É por isso que o SigmaOS na verdade interromperá uma atualização direta do sistema e o direcionará para `sigmaos update`. (Se você realmente sabe o que está fazendo, a proteção informará como ignorá-la para uma única transação.)

### Revertendo atualizações problemáticas

Se você algum dia tiver um problema depois de fazer uma atualização, pode reverter seu sistema para o snapshot tirado antes da atualização. Basta reiniciar e escolher no menu de inicialização o snapshot de antes de você iniciar a atualização.

![bootloader](../images/bootloader.webp)

Se de alguma forma seus arquivos de configuração forem corrompidos, você também pode executar uma reinstalação do SigmaOS usando `sigmaos reinstall` no terminal. Isso reinstalará todos os pacotes padrão do SigmaOS, colocará você no stable (edge no Apple Silicon) e fará downgrade de qualquer pacote que esteja novo demais, além de redefinir todos os arquivos de configuração. Observe que todas as suas alterações de configuração de usuário nos padrões do SigmaOS serão sobrescritas ao fazer isso!

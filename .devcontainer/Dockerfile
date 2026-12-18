FROM public.ecr.aws/glue/aws-glue-libs:6.0

USER root

RUN set -eux; \
    printf '[main]\nsslverify=false\n' > /etc/dnf/dnf.conf; \
    dnf -y install zsh git; \
    dnf clean all; \
    rm -rf /var/cache/dnf

RUN set -eux; \
    usermod -s /bin/zsh hadoop; \
    GIT_SSL_NO_VERIFY=true git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git /home/hadoop/.oh-my-zsh; \
    cp /home/hadoop/.oh-my-zsh/templates/zshrc.zsh-template /home/hadoop/.zshrc; \
    chown -R hadoop:hadoop /home/hadoop/.oh-my-zsh /home/hadoop/.zshrc

USER hadoop

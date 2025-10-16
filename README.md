# Criação dos recursos Azure para ambiente Portal de Programação
## Login na Azure
Antes de tudo efetue o login na conta da AZ com permissão para criação dos recursos:
```console
$ az login
```

## Para apontar para o ambiente correto
```console
$ terraform init 
```

## Para verificar as alteração que serão realizadas 
```console
$ terraform plan
```

## Para criar / atualizar resource group e todos os recursos
```console
$ terraform apply 
```

## Para destruir resource group e todos os recursos
```console
$ terraform destroy 
```

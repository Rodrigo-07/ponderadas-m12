# Kubernetes HPA Demo Simples

Demonstração básica de escalabilidade automática no Kubernetes usando HPA (Horizontal Pod Autoscaler).

## Vídeo de demonstração

[Vídeo](https://youtu.be/pufw4XRFu2U)

## O que faz

- Aplicação PHP simples que pode simular carga de CPU
- HPA que escala automaticamente de 2 a 5 pods baseado no uso de CPU
- Scripts simples para setup e teste
- **Sistema completo de captura e análise de métricas**

## Pré-requisitos

- Docker
- kubectl  
- kind ou minikube

## Como usar

1. **Setup inicial**:
```bash
./scripts/setup.sh
```

2. **Testar escalabilidade (básico)**:
```bash
./scripts/load-test.sh
```
3. **Acessar aplicação**:
```bash
kubectl port-forward svc/php-app-service 8080:80
# Acesse http://localhost:8080
```

4. **Monitorar HPA**:
```bash
watch kubectl get hpa
```

## 📊 Sistema de Análise de Resultados

### Teste com Captura de Métricas
O script `load-test.sh` executa um teste completo e salva os resultados `kubectl get hpa`

### Arquivos Gerados
Cada teste cria um diretório `test_results_YYYYMMDD_HHMMSS/` com os resultados em um txt.


## Estrutura

```
├── app/index.php           # Aplicação PHP
├── k8s/
│   ├── deployment.yaml     # Deploy da aplicação
│   ├── service.yaml        # Exposição da aplicação
│   ├── hpa.yaml           # Configuração HPA
│   └── metrics-server.yaml # Servidor de métricas
└── scripts/
    ├── setup.sh                    # Setup automático
    ├── load-test.sh               # Teste de carga básico
    └── cleanup.sh                 # Limpeza
```

## 🎯 Fluxo Completo Recomendado

1. **Setup**: `./scripts/setup.sh`
2. **Teste**: `./scripts/load-test.sh`
3. **Limpeza**: `./scripts/cleanup.sh`

## Limpeza

```bash
./scripts/cleanup.sh
```

## Análise dos resultados

Analisando um dos resultados [executados](results/load_test_20250922_233609/hpa_results.txt) é possível ver o funcionamento esperado do HPA. Inicialmente, a aplicação estava ociosa (1% de CPU) e manteve 2 pods. Quando a carga subiu, o consumo chegou a 250%, forçando o HPA a escalar rapidamente até o máximo de 5 réplicas. Com mais pods, a média caiu para ~100%, mas ainda acima da meta de 50%, por isso permaneceu no limite. Após a carga parar, o HPA aguardou um tempo de estabilização e só então reduziu de 5 para 2 pods. Esse comportamento confirma que o HPA escala agressivamente para cima e de forma conservadora para baixo, garantindo desempenho e estabilidade.
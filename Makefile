BIN := build/bin/bootstrap

all: $(BIN)

$(BIN): main.go go.mod go.sum
	GOOS=linux GOARCH=amd64 CGO_ENABLED=0 go build -trimpath -tags lambda.norpc -ldflags '-s -w' -o $@ .

.PHONY: all init plan apply destroy

init:
	terraform init

plan: $(BIN)
	terraform plan

apply: $(BIN)
	terraform apply

destroy: $(BIN)
	terraform destroy

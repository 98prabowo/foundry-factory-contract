.PHONY: deploy upgrade size test

ifeq (,$(wildcard ./.env))
  $(error .env file not found! Please create one.)
else
  include .env
  export $(shell sed 's/=.*//' .env)
endif

deploy:
	@clear
	@forge script script/DeployVault.s.sol:DeployVault \
		--rpc-url base-sepolia \
		--broadcast \
		--verify

upgrade:
	@clear
	@forge script script/UpgradeVault.s.sol:UpgradeVault \
		--rpc-url sepolia-rpc \
		--broadcast \
		--verify -vv

size:
	@clear
	@forge build --sizes

test:
	@clear
	@echo start test...
	@forge test -vvv

.PHONY: build run test servicetest integrationtest

build:
	swift build

run:
	swift run App

test:
	swift test

servicetest:
	swift test --filter TodoServiceTests

integrationtest:
	swift test --filter HTTPIntegrationTests

.PHONY: check fmt validate test

check: fmt validate test

fmt:
	tofu fmt -check -recursive

validate:
	tofu init -input=false > /dev/null
	tofu validate

test:
	tofu test

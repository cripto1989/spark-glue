JOB_NAME ?= hello-world
SCRIPT ?= hello_world.py

.PHONY: run
run:
	spark-submit --master local[*] --conf spark.ui.port=4040 $(SCRIPT) --JOB_NAME=$(JOB_NAME)

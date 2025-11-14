APP_NAME=flask-kube-demo
IMAGE=your-dockerhub-user/$(APP_NAME)

build:
	docker build -t $(IMAGE) .

push:
	docker push $(IMAGE)

run:
	docker run -p 8080:8080 $(IMAGE)

kube-apply:
	kubectl apply -f stack.yml

kube-delete:
	kubectl delete -f stack.yml

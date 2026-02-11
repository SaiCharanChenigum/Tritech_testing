pip3 install -r requirements-dev.txt
pre-commit install
pre-commit install --hook-type pre-push

echo "✅ Development environment ready."

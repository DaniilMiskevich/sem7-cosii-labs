FROM quay.io/jupyter/julia-notebook:julia-1.12.7

RUN julia -e 'using Pkg; Pkg.Apps.add("JuliaFormatter")'
RUN python -m pip install --no-cache-dir jupyterlab-lsp jupyterlab-vim jupyterlab-code-formatter

ENV PATH="${PATH}":"/opt/julia/bin"

WORKDIR /home/jovyan/work/
EXPOSE 8888

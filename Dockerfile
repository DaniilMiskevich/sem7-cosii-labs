FROM quay.io/jupyter/julia-notebook:julia-1.12.7

RUN python -m pip install --no-cache-dir jupyterlab-lsp jupyterlab-vim jupyterlab-code-formatter jupyter-collaboration
RUN julia -e 'using Pkg; Pkg.add("LanguageServer"); Pkg.Apps.add("JuliaFormatter")'

ENV PATH="${PATH}":"/opt/julia/bin"

WORKDIR /home/jovyan/work/
EXPOSE 8888

FROM golang:1.27.5@sha256:3e9fdd830830e9c6005d172aefd8a14aa1fd193c9975c6cb244b7810173f6d1a@sha256:3e9fdd830830e9c6005d172aefd8a14aa1fd193c9975c6cb244b7810173f6d1a AS builder
WORKDIR /builddir
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -o syncthing_exporter .

FROM gcr.io/distroless/static-debian13:nonroot
COPY --from=builder /builddir/syncthing_exporter /bin/syncthing_exporter
EXPOSE 9093
ENTRYPOINT ["/bin/syncthing_exporter"]

module qero

go 1.27

require (
	github.com/skip2/go-qrcode v0.0.0-20200617195104-da1b6568686e
	go.leapkit.dev/core v0.5.5
	maragu.dev/gomponents v1.2.0
	maragu.dev/gomponents-htmx v0.6.1
)

require (
	github.com/fsnotify/fsnotify v1.10.1 // indirect
	github.com/lib/pq v1.12.3 // indirect
	github.com/mattn/go-sqlite3 v1.14.55 // indirect
	github.com/spf13/pflag v1.0.6 // indirect
	go.antoniopagano.com/tailo v0.0.11 // indirect
	go.leapkit.dev/tools v0.2.5 // indirect
	golang.org/x/sys v0.51.0 // indirect
)

tool (
	go.antoniopagano.com/tailo
	go.leapkit.dev/tools/db
	go.leapkit.dev/tools/dev
)

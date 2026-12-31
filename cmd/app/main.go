package main

import (
	"context"
	"log/slog"
	"os"
	"os/signal"
	"syscall"

	"qero/internal"

	"go.leapkit.dev/core/env"
)

func main() {
	slog.SetDefault(slog.New(slog.NewJSONHandler(os.Stdout, nil)))

	if err := env.Load(); err != nil {
		slog.Error("loading .env file", "error", err)
	}

	ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer stop()

	s := internal.New()
	slog.Info("server started", "addr", s.Addr())

	if err := s.ListenAndServe(ctx); err != nil {
		slog.Error("server stopped", "error", err)
		os.Exit(1)
	}
}

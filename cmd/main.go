package main

import (
	"fmt"
	"log"
	"net/http"

	"github.com/Hunter-Hancock/dbproject/routes"
)

func main() {

	server := &http.Server{
		Addr:    ":3000",
		Handler: routes.RegisterRoutes(),
	}

	fmt.Println("Server Started")

	if err := server.ListenAndServe(); err != nil && err != http.ErrServerClosed {
		log.Fatal(err)
	}
}

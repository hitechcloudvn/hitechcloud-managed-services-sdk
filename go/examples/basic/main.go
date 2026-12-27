// Example: credentials come from HITECHCLOUD_TOKEN.
package main

import (
	"context"
	"fmt"
	"log"

	managedservices "github.com/hitechcloudvn/hitechcloud-managed-services-sdk/go"
)

func main() {
	client, err := managedservices.NewClient(managedservices.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Services.Service(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}

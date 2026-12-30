// Quoka Ad API – Go example
// Usage: PILOTERR_API_KEY=your-key go run ad.go
package main

import (
	"bytes"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"net/url"
	"os"
	"time"
)

func main() {
	params := url.Values{}
	params.Set("query", "https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/wassersport/boote/motorboote/anzeige/motorboot-sloep-schaluppe-konsolenboot-mit-15-ps-motor/74e9d4633d127374ee10f5dd5e63g630.html")

	req, _ := http.NewRequest("GET", "https://api.piloterr.com/v2/quoka/ad?"+params.Encode(), nil)
	req.Header.Set("x-api-key", os.Getenv("PILOTERR_API_KEY"))

	client := &http.Client{Timeout: 120 * time.Second}
	resp, err := client.Do(req)
	if err != nil {
		panic(err)
	}
	defer resp.Body.Close()

	body, _ := io.ReadAll(resp.Body)
	if resp.StatusCode != http.StatusOK {
		fmt.Fprintf(os.Stderr, "Piloterr error %d: %s\n", resp.StatusCode, body)
		os.Exit(1)
	}

	var pretty bytes.Buffer
	json.Indent(&pretty, body, "", "  ")
	fmt.Println(pretty.String())
}

package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan<- string, count int) {
	for i := 1; i <= count; i++ {
		// Simula algum trabalho
		time.Sleep(time.Millisecond * 500)
		message := fmt.Sprintf("Mensagem %d produzida em %v\n", i, time.Now())
		ch <- message
		fmt.Printf("Enviado: %s", message)
	}
	close(ch)
}

func consumer(ch <-chan string, filename string) {
	file, err := os.Create(filename)
	if err != nil {
		fmt.Printf("Erro ao criar arquivo: %v\n", err)
		return
	}
	defer file.Close()

	for message := range ch {
		_, err := file.WriteString(message)
		if err != nil {
			fmt.Printf("Erro ao escrever no arquivo: %v\n", err)
			return
		}
		fmt.Printf("Salvo no arquivo: %s", message)
	}
	fmt.Printf("Dados salvos no arquivo: %s\n", filename)
}

func generateRandomFilename() string {
	rand.Seed(time.Now().UnixNano())
	b := make([]byte, 10)
	for i := range b {
		b[i] = byte('a' + rand.Intn(26))
	}
	return fmt.Sprintf("dados_%s.txt", string(b))
}

func main() {
	// Cria um canal para comunicação entre goroutines
	ch := make(chan string, 5) // Buffer de 5 para evitar blocking imediato

	// Gera nome aleatório para o arquivo
	filename := generateRandomFilename()

	// Inicia a goroutine produtora
	go producer(ch, 10)

	// Inicia a goroutine consumidora que salva no arquivo
	go consumer(ch, filename)

	// Aguarda tempo suficiente para que todas as goroutines terminem
	time.Sleep(time.Second * 8)
	fmt.Println("Programa finalizado!")
}
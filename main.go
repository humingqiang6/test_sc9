package main

import (
	"fmt"
	"math/rand"
	"os"
	"sync"
	"time"
)

func worker(id int, jobs <-chan int, results chan<- string, wg *sync.WaitGroup) {
	defer wg.Done()
	
	for job := range jobs {
		// Simula algum trabalho
		time.Sleep(time.Millisecond * time.Duration(rand.Intn(1000)))
		
		result := fmt.Sprintf("Worker %d processou o job %d\n", id, job)
		results <- result
	}
}

func main() {
	rand.Seed(time.Now().UnixNano())
	
	// Cria canais
	jobs := make(chan int, 100)
	results := make(chan string, 100)
	
	// Número de workers
	numWorkers := 3
	var wg sync.WaitGroup
	
	// Inicia os workers
	for i := 1; i <= numWorkers; i++ {
		wg.Add(1)
		go worker(i, jobs, results, &wg)
	}
	
	// Envia jobs para o canal
	go func() {
		for i := 1; i <= 10; i++ {
			jobs <- i
		}
		close(jobs)
	}()
	
	// Fecha o canal de resultados quando todos os workers terminarem
	go func() {
		wg.Wait()
		close(results)
	}()
	
	// Coleta os resultados
	var allResults []string
	for result := range results {
		allResults = append(allResults, result)
		fmt.Print(result)
	}
	
	// Gera um nome de arquivo aleatório
	filename := fmt.Sprintf("resultado_%d.txt", rand.Intn(10000))
	
	// Escreve os resultados em um arquivo
	file, err := os.Create(filename)
	if err != nil {
		fmt.Printf("Erro ao criar arquivo: %v\n", err)
		return
	}
	defer file.Close()
	
	for _, result := range allResults {
		_, err := file.WriteString(result)
		if err != nil {
			fmt.Printf("Erro ao escrever no arquivo: %v\n", err)
			return
		}
	}
	
	fmt.Printf("Resultados salvos no arquivo: %s\n", filename)
}
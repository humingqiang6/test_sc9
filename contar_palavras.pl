#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Texto de exemplo para contar palavras
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e únicas. 
As palavras serão contadas e salvas em um arquivo temporário. Cada palavra terá sua contagem registrada no hash.";

# Cria um hash para armazenar as contagens
my %contagem_palavras = ();

# Remove pontuação e converte para minúsculas
$texto =~ s/[^\w\s]/ /g;
$texto = lc($texto);

# Divide o texto em palavras
my @palavras = split(/\s+/, $texto);

# Conta as palavras
foreach my $palavra (@palavras) {
    # Remove espaços vazios
    next if $palavra eq '';
    $contagem_palavras{$palavra}++;
}

# Gera um nome de arquivo aleatório
my ($fh, $nome_arquivo) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print "Arquivo de saída: $nome_arquivo\n";

# Escreve as contagens no arquivo
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Contagem de palavras concluída e salva em $nome_arquivo\n";
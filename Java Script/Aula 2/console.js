// Operadores relacionais
// > Maior 
// < Menor 
// >= Maior ou Igual
// <= Menor ou Igual
// == Igual
// === Estritamente igual
// != Diferente
// !== Estritamente diferente
// let numeroUm = 4;
// let numeroDois = 6;

// console.log(`O número ${numeroUm} é maior que ${numeroDois} ? ${numeroUm > numeroDois}`);
// console.log(`O número ${numeroUm} é menor que ${numeroDois} ? ${numeroUm < numeroDois}`);
// console.log(`O número ${numeroUm} é maior ou igual a ${numeroDois} ? ${numeroUm >= numeroDois}`);
// console.log(`O número ${numeroUm} é menor ou igual a ${numeroDois} ? ${numeroUm <= numeroDois}`);
// console.log(`O número ${numeroUm} é igual a ${numeroDois} ? ${numeroUm == numeroDois}`);
// console.log(`O número ${numeroUm} é estritamente igual a ${numeroDois} ? ${numeroUm === numeroDois}`);
// console.log(`O número ${numeroUm} é diferente ${numeroDois} ? ${numeroUm != numeroDois}`);
// console.log(`O número ${numeroUm} é estritamente diferente ${numeroDois} ? ${numeroUm !== numeroDois}`);

//Operadores Lógicos
//&& E
// Entrar em um show
// let idade = 20;
// let possuiIngresso = true;
// // console.log(typeof possuiIngresso);
// console.log(idade >= 18 && possuiIngresso === true);

// //  OU ||
// // entrada clube
// let possuiCarteirinha = false;
// let possuiConvite = true;
// console.log(possuiCarteirinha || possuiConvite);

// // Não!
// let estaChovendo = false;
// console.log(!estaChovendo);

// Se e SeNão - Condições ( Estado-circunstância- exigência- característica)

// Verificar se uma pessoa é maior de idade 
// let idade = 5;
// if(idade >= 18){
//     console.log("Você é maior de idade!")
// }else{
//     console.log("Você é menor de idade!")
// }

// let nota = 7;

// if (nota >= 9 ){
//     console.log("Nota excelente!");
// } else if (nota >= 7){
//     console.log("Nota Boa")
// } else if ( nota >= 5){
//     console.log("Nota Regular")
// }else if (nota >= 3){
//     console.log("Nota ruim")
// }else{
//     console.log("Nota péssima")
// }

// let nota = 8;
// let frequencia = 80;

// if (nota >= 7 && frequencia >= 75){
//     console.log("Aluno aprovado!");
// }else if(nota >= 5 && frequencia >= 60){
//     console.log("Aluno de recuperação!")
// }else{
//     console.log("Aluno reprovado!")
// }

// Exercicio 1 - Número positivo ou negativo
// let numero = -15
// let numeroDois = 153;
// let numeroTres = -90;

// if (numero > 0){
//     console.log(`O número ${numero} é positivo`)
// }else{
//     console.log(`O número ${numero} é negativo`)
// }

// if (numeroDois > 0){
//     console.log(`O número ${numeroDois} é positivo`)
// }else{
//     console.log(`O número ${numeroDois} é negativo`)
// }

// if (numeroTres > 0){
//     console.log(`O número ${numeroTres} é positivo`)
// }else{
//     console.log(`O número ${numeroTres} é negativo`)
// }

// Exercicio 2 - Par ou Impar
let numeroQuatro = 3456;
let numeroCinco = 8857;
let numeroSeis = 1234565432;

if( numeroQuatro / 2) {
    console.log(`O número ${numeroQuatro} é par`)
} else {
    console.log(`O número ${numeroQuatro} é impar`)
}

// Exercício 3 - Maior Número
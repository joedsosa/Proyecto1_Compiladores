fn suma(a: i32, b: i32) -> i32 {
    let resultado: i32 = a + b;
    return resultado;
}

fn resta(a: i32, b: i32) -> i32 {
    let resultado: i32 = a - b;
    return resultado;
}

fn multiplicar(a: i32, b: i32) -> i32 {
    let resultado: i32 = a * b;
    return resultado;
}

fn dividir(a: i32, b: i32) -> i32 {
    let resultado: i32 = a / b;
    return resultado;
}

fn es_mayor(a: i32, b: i32) -> bool {
    let comparacion: bool = a > b;
    return comparacion;
}

fn es_menor(a: i32, b: i32) -> bool {
    let comparacion: bool = a < b;
    return comparacion;
}

fn es_igual(a: i32, b: i32) -> bool {
    let comparacion: bool = a == b;
    return comparacion;
}

fn operador_logico(x: bool, y: bool) -> bool {
    let r1: bool = x && y;
    let r2: bool = x || y;
    let r3: bool = !x;
    return r2;
}

fn caracter_demo(c: char) -> char {
    let letra: char = 'z';
    return letra;
}

fn numero_grande() -> i32 {
    let a: i32 = 100;
    let b: i32 = 20;
    let c: i32 = 5;
    let d: i32 = a + b * c;
    return d;
}

fn evaluar(a: i32, b: i32) -> i32 {
    let x: i32 = a + b;
    let y: i32 = a - b;
    let z: i32 = a * b;

    if (x > y) {
        let temp: i32 = x + z;
        return temp;
    } else {
        let temp: i32 = y + z;
        return temp;
    }
}

fn ciclo_simple(n: i32) -> i32 {
    let contador: i32 = n;
    while (contador > 0) {
        let copia: i32 = contador - 1;
        evaluar(copia, 1);
    }
    return contador;
}

fn operaciones_mixtas() -> i32 {
    let a: i32 = 10;
    let b: i32 = 3;
    let c: i32 = 2;
    let d: i32 = a + b;
    let e: i32 = d * c;
    let f: i32 = e - b;
    let g: i32 = f / c;
    return g;
}

fn comparaciones() -> bool {
    let a: i32 = 8;
    let b: i32 = 12;
    let r1: bool = a < b;
    let r2: bool = a <= b;
    let r3: bool = a >= b;
    let r4: bool = a != b;
    return r1;
}

fn anidado(x: i32, y: i32) -> i32 {
    if (x < y) {
        if (y > 10) {
            let z: i32 = x + y;
            return z;
        } else {
            let z: i32 = y - x;
            return z;
        }
    } else {
        if (x == y) {
            let z: i32 = x * y;
            return z;
        } else {
            let z: i32 = x / 2;
            return z;
        }
    }
}

fn llamadas() -> i32 {
    let a: i32 = suma(2, 3);
    let b: i32 = resta(10, 4);
    let c: i32 = multiplicar(a, b);
    let d: i32 = dividir(c, 2);
    return d;
}

fn demo_booleana() -> bool {
    let a: bool = true;
    let b: bool = false;
    let c: bool = a && b;
    let d: bool = a || b;
    let e: bool = !b;

    if (d == true) {
        return e;
    } else {
        return c;
    }
}

fn bloque_interno() -> i32 {
    let x: i32 = 5;
    {
        let y: i32 = 10;
        {
            let z: i32 = x + y;
            suma(z, 1);
        }
    }
    return x;
}

fn principal() -> i32 {
    let a: i32 = 15;
    let b: i32 = 5;
    let c: i32 = suma(a, b);
    let d: i32 = resta(a, b);
    let e: i32 = multiplicar(c, d);
    let f: i32 = dividir(e, 2);

    es_mayor(c, d);
    es_menor(d, c);
    es_igual(a, b);
    operador_logico(true, false);
    caracter_demo('k');
    numero_grande();
    evaluar(c, d);
    ciclo_simple(3);
    operaciones_mixtas();
    comparaciones();
    anidado(a, b);
    llamadas();
    demo_booleana();
    bloque_interno();

    if (f > 10) {
        let resultado: i32 = f + 1;
        return resultado;
    } else {
        let resultado: i32 = f - 1;
        return resultado;
    }
}

fn main() {
    let inicio: i32 = 1;
    let fin: i32 = 2;
    let total: i32 = suma(inicio, fin);
    let activo: bool = true;
    let letra: char = 'a';

    principal();
    evaluar(total, 5);
    operador_logico(activo, false);
    caracter_demo(letra);

    if (total > 0) {
        let nuevo: i32 = total + 10;
        while (nuevo > 1) {
            let temporal: i32 = nuevo - 1;
            suma(temporal, 2);
        }
    } else {
        let alterno: i32 = 0;
        resta(alterno, 1);
    }

    return;
}
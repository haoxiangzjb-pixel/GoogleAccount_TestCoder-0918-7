class Product {
    id: number;
    название: string;  // name in Russian
    цена: number;     // price in Russian

    constructor(id: number, название: string, цена: number) {
        this.id = id;
        this.название = название;
        this.цена = цена;
    }
}

export { Product };
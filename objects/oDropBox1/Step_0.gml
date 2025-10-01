//MIXING
if (array_length(items) == 1) {
    var a = items[0];


    var ingredients = [a];
    array_sort(ingredients, true);

    switch (a) {
        case "CheapBlackCoffee":
            show_debug_message("Spawning coffee!");
            instance_create_layer(512, 608, "Items", oCheapBlackCoffeeClone);
            break;
			
		case "ArabicaBase":
            show_debug_message("Spawning coffee!");
            instance_create_layer(512, 608, "Items", oArabicaBaseClone);
            break;

        default:
            show_message("Frick ts");
    }

    items = [];
}

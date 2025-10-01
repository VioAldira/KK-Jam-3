//MIXING
if (array_length(items) == 1) {
    var a = items[0];


    var ingredients = [a];
    array_sort(ingredients, true);

    switch (a) {

		 case "ArabicaBeans":
            show_debug_message("Spawning coffee!");
            instance_create_layer(736, 608, "Items", oArabicaPowder);
            break;
		


        default:
            show_message("Nothing interesting happens... 😐");
    }

    items = [];
}


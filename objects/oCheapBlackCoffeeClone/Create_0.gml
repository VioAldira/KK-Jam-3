// oCupOfCoffee1 – Create Event

// Gameplay flags
not_clone = false;
can_be_mixed        = true;
ingredient = false;
item_name           = "CupOfCoffeeClone";
items = [];
can_be_destroyed = true
// Position tracking (for drag)
start_x             = x;
start_y             = y;
drag_offset_x       = 0;
drag_offset_y       = 0;

// Visual setup
image_xscale        = 0.5;
image_yscale        = 0.5;

// Drag/cloning
clone_on_drag       = false;
coffee_type         = "latte";
is_clone            = false;

// State machine
state               = "wait_c2";     // matches your parent collision test
wait_timer          = 0;             // initialize so you can safely do `other.wait_timer = 60`
has_received_coffee = false;         // so the first collision will trigger

// (Only if you ever check/set this on the coffee)
has_set_as_current  = false;

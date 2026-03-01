dialogue = [
    { speaker : "DR. REYES", text : "We've been getting anomalous readings from Sector Zero for 72 hours. Something is very wrong down there.", char_id : "reyes" },
    { speaker : "DR. VOSS",  text : "The corruption is spreading faster than any of our models predicted. Every sensor in the grid is screaming.", char_id : "voss" },
    { speaker : "DR. REYES", text : "I've reviewed the data twelve times. The source isn't natural. This isn't a geological event.", char_id : "reyes" },
    { speaker : "DR. VOSS",  text : "Then what IS it? Because whatever it is, it's alive. It moves. It grows.", char_id : "voss" },
    { speaker : "DR. REYES", text : "That's what terrifies me. We've seen signatures like this before. In the runoff data. In the microplastic surveys.", char_id : "reyes" },
    { speaker : "DR. VOSS",  text : "...You think we caused this.", char_id : "voss" },
    { speaker : "DR. REYES", text : "I think we've been causing this for decades. We just never had to look it in the eye before.", char_id : "reyes" },
    { speaker : "DR. VOSS",  text : "The manned subs are gone, Reyes. We can't send anyone down there.", char_id : "voss" },
    { speaker : "DR. REYES", text : "Then we send something else. Prep Drone-7. It's time someone found out the truth.", char_id : "reyes" },
    { speaker : "SYSTEM",    text : "[ DRONE-7 DEPLOYMENT AUTHORIZED ] [ DESCENDING TO SECTOR ZERO ]", char_id : "none" },
];

line_index  = 0;
char_index  = 0;
type_timer  = 0;
typing      = true;
current_text = "";
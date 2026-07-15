dialogue = [];
line = 0;
text = "";
active = false;

function start_dialogue(_dialogue)
{
    with (Dialogues)
    {
        dialogue = _dialogue;
        line = 0;
        text = dialogue[0];
        active = true;
    }
}
start_dialogue([
"it was a usual day.",
"Я проснулся.",
"Передо мной стояла Катя."
]);
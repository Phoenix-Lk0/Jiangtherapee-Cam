"""Small instruction-level edits from the 11.3 Android release, applied after D8."""

CAM = "Lcom/prismraw/camera/"


def once(text, before, after):
    if text.count(before) != 1:
        raise ValueError(f"Expected one instruction: {before}")
    return text.replace(before, after)


def edit_method(text, name, edit):
    start = text.index(next(line for line in text.splitlines()
                            if line.startswith(".method ") and f" {name}(" in line))
    end = text.index(".end method", start)
    return text[:start] + edit(text[start:end]) + text[end:]


def exposure(text):
    # Only when entering the editor or resetting. Never reset during rendering.
    anchor = f"    iget-object p0, p0, {CAM}ColorActivity;->grade:Lorg/json/JSONObject;"
    for method, target in (("init", "p0"), ("reset", "p1")):
        reset = f"""
    const-string v0, "brightness"
    const/4 v1, 0x0
    invoke-virtual {{{target}, v0, v1}}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
"""
        text = edit_method(text, method, lambda body: once(body, anchor, anchor + reset))
    return text


def night(text):
    owner = CAM + "NightJob;"
    # The worker is v17 in the pinned D8 build. Report the same stages as Nano.
    for number, name in enumerate(("preparingBackend", "waitingAlignment", "preparingFusion"), 1):
        text += f"""
.method private {name}()V
    .locals 3
    iget-object v0, p0, {owner}->listener:{CAM}N7Job$Progress;
    if-eqz v0, :skip
    const/4 v1, -0x{number}
    const/4 v2, 0x0
    invoke-interface {{v0,v1,v2}}, {CAM}N7Job$Progress;->update(II)V
    :skip
    return-void
.end method
"""
    line = next(x for x in text.splitlines() if "NightNet;->load(" in x)
    text = once(text, line, f"    invoke-direct/range {{v17 .. v17}}, {owner}->preparingBackend()V\n" + line)
    line = next(x for x in text.splitlines() if "->measureEnabled:Z" in x and "iput-boolean" in x)
    text = once(text, line, line + f"\n    invoke-direct/range {{v17 .. v17}}, {owner}->waitingAlignment()V")
    text = edit_method(text, "finishPreparation", lambda body: once(
        body, "    return-void", f"    invoke-direct {{p0}}, {owner}->preparingFusion()V\n    return-void"))
    # Night uses every frame and does not emit a dropped-frame heatmap.
    return once(text, next(x for x in text.splitlines() if "->publishHeatmap(" in x), "    nop")


def apply(folder):
    for name, transform in (("JtlExposure", exposure), ("NightJob", night)):
        path = folder / (name + ".smali")
        path.write_text(transform(path.read_text("utf8")), encoding="utf8")

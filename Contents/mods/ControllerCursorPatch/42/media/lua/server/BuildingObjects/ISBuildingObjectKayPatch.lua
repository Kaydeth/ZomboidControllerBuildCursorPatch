local orig_onJoypadPressButton = ISBuildingObject.onJoypadPressButton;

function ISBuildingObject:onJoypadPressButton(joypadIndex, joypadData, button)
    if button == Joypad.AButton then
        self.build = self.canBeBuild
        DoTileBuildingJoyPad(self, true, self.xJoypad, self.yJoypad, self.zJoypad)
    else
        orig_onJoypadPressButton(self, joypadIndex, joypadData, button)
    end
end

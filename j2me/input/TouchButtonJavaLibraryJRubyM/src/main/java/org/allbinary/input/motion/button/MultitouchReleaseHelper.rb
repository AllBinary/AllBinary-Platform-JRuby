#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
#
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
#
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
#
# Created By: Travis Berthelot
# 
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.input.motion.button

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/input/motion/button/ReleaseHelper"

module ::Org; module Allbinary; module Input; module Motion; module Button

class MultitouchReleaseHelper < ReleaseHelper
    

    def initialize(touchButtonRecognizer)
        super(touchButtonRecognizer)
    end
    

    # throws Exception
    def release(touchButtonInput, deviceId)
        cancelTouchButtonInput = CancelTouchButtonInputFactory.getInstance().getCancel(touchButtonInput)
        nextTouchButtonInput = nil
        gameKeyEvent = nil
        index = ((((@touchButtonRecognizer.currentlyPressedTouchButtonSingleton.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            nextTouchButtonInput = @touchButtonRecognizer.currentlyPressedTouchButtonSingleton.get(index)
            if cancelTouchButtonInput == nextTouchButtonInput
                gameKeyEvent = nextTouchButtonInput.getGameKeyEvent()
                @touchButtonRecognizer.upGameKeyEventHandler.fireEvent(gameKeyEvent)
                @touchButtonRecognizer.upGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent)
                @touchButtonRecognizer.currentlyPressedTouchButtonSingleton.removeAt(index)
            end
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    java_overload :release, 2, -> { [TouchButtonInput, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(TouchButtonInput)) && java_overload_args[1].is_a?(::Integer) end
end

module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
autoload :CancelTouchButtonInputFactory, "org/allbinary/input/motion/button/CancelTouchButtonInputFactory" unless const_defined?(:CancelTouchButtonInputFactory, false)
autoload :TouchButtonInput, "org/allbinary/input/motion/button/TouchButtonInput" unless const_defined?(:TouchButtonInput, false)
autoload :TouchButtonRecognizer, "org/allbinary/input/motion/button/TouchButtonRecognizer" unless const_defined?(:TouchButtonRecognizer, false)

end; end; end; end; end


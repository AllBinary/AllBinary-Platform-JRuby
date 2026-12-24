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
# package org.allbinary.game.input

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Input

class GameInputProcessorUtil
    

    def self.init(inputProcessorArray)
        noInputProcessor = GameInputProcessor.getInstance()
        total = InputFactory.getInstance().MAX
        index = 0
        while index < total
            inputProcessorCanBeNull = inputProcessorArray[index]
            if inputProcessorCanBeNull == nil
                inputProcessorArray[index] = noInputProcessor
            end
            index += 1
        end
    end
end

autoload :GameInputProcessor, "org/allbinary/game/input/GameInputProcessor" unless const_defined?(:GameInputProcessor, false)
autoload :InputFactory, "org/allbinary/game/input/InputFactory" unless const_defined?(:InputFactory, false)

end; end; end; end


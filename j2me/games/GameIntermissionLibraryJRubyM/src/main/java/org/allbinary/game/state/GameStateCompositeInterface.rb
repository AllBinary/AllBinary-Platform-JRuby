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
# package org.allbinary.game.state

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module State

module GameStateCompositeInterface
    

    # throws Exception
    def setGameState(gameState)
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def getGameState()
        return super if defined?(super)
        raise NotImplementedError
    end
end

autoload :GameState, "org/allbinary/game/state/GameState" unless const_defined?(:GameState, false)

end; end; end; end


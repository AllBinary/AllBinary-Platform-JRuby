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
# package org.allbinary.game

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game

module IntermissionCompositeInterface
    

    def getStartIntermissionInterface()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def getEndLevelIntermissionInterface()
        return super if defined?(super)
        raise NotImplementedError
    end
end

autoload :IntermissionInterface, "org/allbinary/game/IntermissionInterface" unless const_defined?(:IntermissionInterface, false)

end; end; end


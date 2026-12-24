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
# package org.allbinary.game.init

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Init

module GameInitializationInterfaceFactoryInterface
    

    def getInstance()
        return super if defined?(super)
        raise NotImplementedError
    end
end

autoload :GameInitializationInterface, "org/allbinary/game/init/GameInitializationInterface" unless const_defined?(:GameInitializationInterface, false)

end; end; end; end


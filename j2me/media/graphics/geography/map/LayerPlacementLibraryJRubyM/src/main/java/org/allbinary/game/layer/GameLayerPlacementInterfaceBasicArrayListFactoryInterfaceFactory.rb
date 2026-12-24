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
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

module GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory
    

    def getInstance(level)
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def size()
        return super if defined?(super)
        raise NotImplementedError
    end
end

autoload :LayerPlacementInterfaceBasicArrayListFactoryInterface, "org/allbinary/game/layer/LayerPlacementInterfaceBasicArrayListFactoryInterface" unless const_defined?(:LayerPlacementInterfaceBasicArrayListFactoryInterface, false)

end; end; end; end


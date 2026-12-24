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
# package org.allbinary.game.layer.pickup

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/layer/LayerInterfaceFactoryInterface"
require "org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactoryInterface"

module ::Org; module Allbinary; module Game; module Layer; module Pickup

module CountedPickedUpLayerInterfaceFactoryInterface
    include PickedUpLayerInterfaceFactoryInterface
    include ::Org::Allbinary::Layer::LayerInterfaceFactoryInterface
    

    def getId()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getId, 0
    

    def getTotal()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTotal, 0
end

end; end; end; end; end


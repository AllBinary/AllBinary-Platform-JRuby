# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.view

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/view/ViewPositionFactoryInterface"

module ::Org; module Allbinary; module Game; module View

class StaticTileLayerViewPositionFactory
    include ::Org::Allbinary::View::ViewPositionFactoryInterface
    

    # throws Exception
    def getInstance()
        return StaticTileLayerIntoPositionViewPosition.new()
    end
    java_overload :getInstance, 0
end

module ::Org; module Allbinary; module View; autoload :ViewPositionBase, "org/allbinary/view/ViewPositionBase" unless const_defined?(:ViewPositionBase, false); end; end; end
autoload :StaticTileLayerIntoPositionViewPosition, "org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition" unless const_defined?(:StaticTileLayerIntoPositionViewPosition, false)

end; end; end; end


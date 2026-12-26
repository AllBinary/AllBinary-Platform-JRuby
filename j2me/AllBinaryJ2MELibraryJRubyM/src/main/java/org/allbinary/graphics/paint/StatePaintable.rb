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
# package org.allbinary.graphics.paint

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/graphics/displayable/StateControlledInterface"
require "org/allbinary/graphics/paint/Paintable"

module ::Org; module Allbinary; module Graphics; module Paint

class StatePaintable < Paintable
    include ::Org::Allbinary::Graphics::Displayable::StateControlledInterface
    

    def initialize()
        super()
    end
    

    def setState(state)
    end
    java_overload :setState, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
end

end; end; end; end


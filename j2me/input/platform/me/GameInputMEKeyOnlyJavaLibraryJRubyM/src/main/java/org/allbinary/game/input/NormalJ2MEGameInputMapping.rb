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
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/input/J2MEGameInputMapping"

module ::Org; module Allbinary; module Game; module Input

class NormalJ2MEGameInputMapping < J2MEGameInputMapping
    

    def getDefault()
        return NormalJ2MEDefaultGameInputMapping.new().getInputMapping()
    end
    java_overload :getDefault, 0
end

module ::Org; module Allbinary; module Game; module Input; module Mapping; autoload :InputToGameKeyMapping, "org/allbinary/game/input/mapping/InputToGameKeyMapping" unless const_defined?(:InputToGameKeyMapping, false); end; end; end; end; end
autoload :NormalJ2MEDefaultGameInputMapping, "org/allbinary/game/input/NormalJ2MEDefaultGameInputMapping" unless const_defined?(:NormalJ2MEDefaultGameInputMapping, false)

end; end; end; end


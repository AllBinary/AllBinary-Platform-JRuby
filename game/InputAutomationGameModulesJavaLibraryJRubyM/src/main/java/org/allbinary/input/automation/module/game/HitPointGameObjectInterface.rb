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
# package org.allbinary.input.automation.module.game

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/input/automation/module/game/MeteredGameObjectInterface"

module ::Org; module Allbinary; module Input; module Automation; module ModulePackage; module Game

module HitPointGameObjectInterface
    include MeteredGameObjectInterface
    

    def isMoreThan(aFloat)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :isMoreThan, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) end
    

    def isCloseDeath()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :isCloseDeath, 0
    

    def isDamaged()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :isDamaged, 0
end

end; end; end; end; end; end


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
# package org.allbinary.game.combat.damage

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/layer/NamedInterface"

module ::Org; module Allbinary; module Game; module Combat; module Damage

module DamageableInterface
    include ::Org::Allbinary::Layer::NamedInterface
    

    # throws Exception
    def damage(damage, damageType)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :damage, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def getDamage(damageType)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getDamage, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
end

end; end; end; end; end


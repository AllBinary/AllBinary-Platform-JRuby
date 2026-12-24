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
# package org.allbinary.game.collision

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/collision/CollidableBaseBehaviorFactory"

module ::Org; module Allbinary; module Game; module Collision

class CollidableAlwaysPickupNeverCollideBehaviorFactory < CollidableBaseBehaviorFactory
    attr_accessor :instance

    def jfields_org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehaviorFactory
        @instance = CollidableAlwaysPickupNeverCollideBehavior.new()
    end

    def initialize
        super()
        jfields_org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehaviorFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehaviorFactory_instanceC
    end
    

    def createBehavior()
        return @instance
    end
    java_overload :createBehavior, 0

    def self.instanceC()
        CollidableAlwaysPickupNeverCollideBehaviorFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehaviorFactory_instanceC) ? @@jfields_org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehaviorFactory_instanceC : nil
    end

    def self.instanceC=(value)
        CollidableAlwaysPickupNeverCollideBehaviorFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehaviorFactory_instanceC = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehaviorFactory_instanceC = CollidableAlwaysPickupNeverCollideBehaviorFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            CollidableAlwaysPickupNeverCollideBehaviorFactory.java_static_fields
            return CollidableAlwaysPickupNeverCollideBehaviorFactory.const_get(name, false) if CollidableAlwaysPickupNeverCollideBehaviorFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :CollidableAlwaysPickupNeverCollideBehavior, "org/allbinary/game/collision/CollidableAlwaysPickupNeverCollideBehavior" unless const_defined?(:CollidableAlwaysPickupNeverCollideBehavior, false)
autoload :CollidableBaseBehavior, "org/allbinary/game/collision/CollidableBaseBehavior" unless const_defined?(:CollidableBaseBehavior, false)

begin
    CollidableAlwaysPickupNeverCollideBehaviorFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end


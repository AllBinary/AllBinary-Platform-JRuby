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
# package org.allbinary.physics.movement

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Physics; module Movement

class NoMovementFactory
    attr_accessor :movement

    def jfields_org_allbinary_physics_movement_NoMovementFactory
        @movement = Movement.new()
    end

    def initialize
        jfields_org_allbinary_physics_movement_NoMovementFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_physics_movement_NoMovementFactory_instance
    end
    

    def getMovmentInstance()
        return @movement
    end

    def self.instance()
        NoMovementFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_physics_movement_NoMovementFactory_instance) ? @@jfields_org_allbinary_physics_movement_NoMovementFactory_instance : nil
    end

    def self.instance=(value)
        NoMovementFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_physics_movement_NoMovementFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_physics_movement_NoMovementFactory_instance = NoMovementFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NoMovementFactory.java_static_fields
            return NoMovementFactory.const_get(name, false) if NoMovementFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :Movement, "org/allbinary/physics/movement/Movement" unless const_defined?(:Movement, false)

begin
    NoMovementFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end


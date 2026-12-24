# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.animation

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Animation

class AnimationBehaviorFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_animation_AnimationBehaviorFactory_instance
    end
    

    def getOrCreateInstance()
        return AnimationBehavior.getInstance()
    end

    def self.instance()
        AnimationBehaviorFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_animation_AnimationBehaviorFactory_instance) ? @@jfields_org_allbinary_animation_AnimationBehaviorFactory_instance : nil
    end

    def self.instance=(value)
        AnimationBehaviorFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_animation_AnimationBehaviorFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_animation_AnimationBehaviorFactory_instance = AnimationBehaviorFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AnimationBehaviorFactory.java_static_fields
            return AnimationBehaviorFactory.const_get(name, false) if AnimationBehaviorFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false)

begin
    AnimationBehaviorFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end


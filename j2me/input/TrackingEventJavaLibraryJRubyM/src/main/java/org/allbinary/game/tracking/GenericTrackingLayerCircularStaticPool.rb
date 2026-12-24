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
# package org.allbinary.game.tracking

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/layer/AllBinaryLayerCircularPool"

module ::Org; module Allbinary; module Game; module Tracking

class GenericTrackingLayerCircularStaticPool < ::Org::Allbinary::Layer::AllBinaryLayerCircularPool
    

    def initialize()
        super()
    end
    

    def self.getInstance()
        return SINGLETON
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, GenericTrackingLayerCircularStaticPool.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            GenericTrackingLayerCircularStaticPool.java_static_fields
            return GenericTrackingLayerCircularStaticPool.const_get(name, false) if GenericTrackingLayerCircularStaticPool.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GenericTrackingLayerCircularStaticPool.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end


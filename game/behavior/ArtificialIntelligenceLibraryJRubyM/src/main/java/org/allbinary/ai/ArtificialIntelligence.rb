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
# package org.allbinary.ai

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/ai/ArtificialIntelligenceInterface"

module ::Org; module Allbinary; module Ai

class ArtificialIntelligence
    include ArtificialIntelligenceInterface
    

    def self.getInstance()
        return @@jfields_org_allbinary_ai_ArtificialIntelligence_instance
    end
    

    def initialize()
    end
    

    # throws Exception
    def processAI(layerManager)
    end
    java_overload :processAI, 1
    

    def getId()
        return 1
    end
    java_overload :getId, 0

    def self.instance()
        ArtificialIntelligence.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_ai_ArtificialIntelligence_instance) ? @@jfields_org_allbinary_ai_ArtificialIntelligence_instance : nil
    end

    def self.instance=(value)
        ArtificialIntelligence.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_ai_ArtificialIntelligence_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:AI_ID, 2)
        begin
            @@jfields_org_allbinary_ai_ArtificialIntelligence_instance = ArtificialIntelligence.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:AI_ID].include?(name)
            ArtificialIntelligence.java_static_fields
            return ArtificialIntelligence.const_get(name, false) if ArtificialIntelligence.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayerManager, "org/allbinary/layer/AllBinaryLayerManager" unless const_defined?(:AllBinaryLayerManager, false); end; end; end

begin
    ArtificialIntelligence.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end


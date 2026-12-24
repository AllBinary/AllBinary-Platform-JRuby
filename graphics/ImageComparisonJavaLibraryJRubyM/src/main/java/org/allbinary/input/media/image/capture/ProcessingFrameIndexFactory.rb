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
# package org.allbinary.input.media.image.capture

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Input; module Media; module Image; module Capture

class ProcessingFrameIndexFactory
    

    def initialize()
    end
    

    def self.next_()
        java_monitor.synchronize do
        return (jp = @@currentFrame; @@currentFrame = ((jw = (@@currentFrame + 1)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808); jp)
        end
    end

    def self.currentFrame()
        ProcessingFrameIndexFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@currentFrame) ? @@currentFrame : nil
    end

    def self.currentFrame=(value)
        ProcessingFrameIndexFactory.java_static_fields unless @java_static_fields_started
        @@currentFrame = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        @@currentFrame = 0
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ProcessingFrameIndexFactory.java_static_fields
            return ProcessingFrameIndexFactory.const_get(name, false) if ProcessingFrameIndexFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    ProcessingFrameIndexFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end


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
# package org.allbinary.media

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/AllBinaryVibrationME"

module ::Org; module Allbinary; module Media

class AllBinaryNoVibration < AllBinaryVibrationME
    

    def vibrate(duration, type, volume)
    end
    java_overload :vibrate, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NO_VIBRATION, AllBinaryNoVibration.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NO_VIBRATION].include?(name)
            AllBinaryNoVibration.java_static_fields
            return AllBinaryNoVibration.const_get(name, false) if AllBinaryNoVibration.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    AllBinaryNoVibration.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end


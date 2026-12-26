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
# package org.allbinary.android.api1

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/android/ActivityFractureUtil"

module ::Org; module Allbinary; module Android; module Api1

class ActivityFractureUtilAPI1 < ::Org::Allbinary::Android::ActivityFractureUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_android_api1_ActivityFractureUtilAPI1_instance
    end
    

    # throws Exception
    def process(activity)
    end
    java_overload :process, 1, -> { [::Android::App::Activity] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Android::App::Activity)) end
    

    def setFullScreen(activity)
        activity.getWindow().setFlags(::Android::View::WindowManager::LayoutParams.FLAG_FULLSCREEN, ::Android::View::WindowManager::LayoutParams.FLAG_FULLSCREEN)
    end
    java_overload :setFullScreen, 1, -> { [::Android::App::Activity] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Android::App::Activity)) end

    def self.instance()
        ActivityFractureUtilAPI1.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_android_api1_ActivityFractureUtilAPI1_instance) ? @@jfields_org_allbinary_android_api1_ActivityFractureUtilAPI1_instance : nil
    end

    def self.instance=(value)
        ActivityFractureUtilAPI1.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_android_api1_ActivityFractureUtilAPI1_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_android_api1_ActivityFractureUtilAPI1_instance = ActivityFractureUtilAPI1.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ActivityFractureUtilAPI1.java_static_fields
            return ActivityFractureUtilAPI1.const_get(name, false) if ActivityFractureUtilAPI1.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Android; module App; autoload :Activity, "android/app/Activity" unless const_defined?(:Activity, false); end; end
module ::Android; module View; autoload :WindowManager, "android/view/WindowManager" unless const_defined?(:WindowManager, false); end; end

begin
    ActivityFractureUtilAPI1.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end


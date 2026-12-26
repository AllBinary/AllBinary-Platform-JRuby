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
# package org.allbinary.android.api19

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/android/api5/ActivityFractureUtilAPI5"

module ::Org; module Allbinary; module Android; module Api19

class ActivityFractureUtilAPI19 < ::Org::Allbinary::Android::Api5::ActivityFractureUtilAPI5
    

    def self.getInstance()
        return @@jfields_org_allbinary_android_api19_ActivityFractureUtilAPI19_instance19
    end
    

    def setFullScreen(activity)
        decorView = activity.getWindow().getDecorView()
        visibility = ::Android::View::View::SYSTEM_UI_FLAG_IMMERSIVE_STICKY | ::Android::View::View::SYSTEM_UI_FLAG_HIDE_NAVIGATION | ::Android::View::View::SYSTEM_UI_FLAG_FULLSCREEN
        decorView.setSystemUiVisibility(visibility)
    end
    java_overload :setFullScreen, 1, -> { [::Android::App::Activity] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Android::App::Activity)) end

    def self.instance19()
        ActivityFractureUtilAPI19.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_android_api19_ActivityFractureUtilAPI19_instance19) ? @@jfields_org_allbinary_android_api19_ActivityFractureUtilAPI19_instance19 : nil
    end

    def self.instance19=(value)
        ActivityFractureUtilAPI19.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_android_api19_ActivityFractureUtilAPI19_instance19 = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_android_api19_ActivityFractureUtilAPI19_instance19 = ActivityFractureUtilAPI19.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ActivityFractureUtilAPI19.java_static_fields
            return ActivityFractureUtilAPI19.const_get(name, false) if ActivityFractureUtilAPI19.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Android; module App; autoload :Activity, "android/app/Activity" unless const_defined?(:Activity, false); end; end
module ::Android; module View; autoload :View, "android/view/View" unless const_defined?(:View, false); end; end

begin
    ActivityFractureUtilAPI19.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end


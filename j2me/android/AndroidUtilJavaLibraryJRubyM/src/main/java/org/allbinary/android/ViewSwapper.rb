# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.android

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Android

class ViewSwapper
    attr_accessor :rootViewId, :activity, :currentMainViewId, :mainViewArray, :topViewArray

    def jfields_org_allbinary_android_ViewSwapper
        @rootViewId = 0 unless instance_variable_defined?(:@rootViewId)
        @activity = nil unless instance_variable_defined?(:@activity)
        @currentMainViewId = -1
        @mainViewArray = ViewSwapper::NULL_VIEW_ARRAY
        @topViewArray = ViewSwapper::NULL_VIEW_ARRAY
    end
    

    def initialize(activity, rootViewId)
        jfields_org_allbinary_android_ViewSwapper
        @activity = activity
        @rootViewId = rootViewId
    end
    

    def setMainViews(viewArray)
        @mainViewArray = viewArray
    end
    

    def setTopViewArray(topViewArray)
        @topViewArray = topViewArray
    end
    

    def setMainView(id)
        viewGroup = @activity.findViewById(@rootViewId)
        if id != @currentMainViewId
            index = 0
            while index < @topViewArray.length
                viewGroup.removeView(@topViewArray[index])
                index += 1
            end
            index = 0
            while index < @mainViewArray.length
                if id != @mainViewArray[index].getId()
                    viewGroup.removeView(@mainViewArray[index])
                end
                index += 1
            end
            index = 0
            while index < @mainViewArray.length
                if id == @mainViewArray[index].getId()
                    viewGroup.addView(@mainViewArray[index])
                    @currentMainViewId = id
                end
                index += 1
            end
            index = 0
            while index < @topViewArray.length
                viewGroup.addView(@topViewArray[index])
                index += 1
            end
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_VIEW_ARRAY, Array.new(0, nil))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_VIEW_ARRAY].include?(name)
            ViewSwapper.java_static_fields
            return ViewSwapper.const_get(name, false) if ViewSwapper.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Android; module App; autoload :Activity, "android/app/Activity" unless const_defined?(:Activity, false); end; end
module ::Android; module View; autoload :View, "android/view/View" unless const_defined?(:View, false); end; end
module ::Android; module View; autoload :ViewGroup, "android/view/ViewGroup" unless const_defined?(:ViewGroup, false); end; end

begin
    ViewSwapper.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end


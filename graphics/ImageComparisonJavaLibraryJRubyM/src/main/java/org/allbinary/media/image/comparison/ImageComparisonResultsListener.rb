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
# package org.allbinary.media.image.comparison

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/util/event/BasicEventListenerInterface"

module ::Org; module Allbinary; module Media; module Image; module Comparison

module ImageComparisonResultsListener
    include ::Org::Allbinary::Logic::Util::Event::BasicEventListenerInterface
    

    def onImageComparisonResultsEvent(imageComparisonResultsEvent)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :onImageComparisonResultsEvent, 1, -> { [ImageComparisonResultsEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(ImageComparisonResultsEvent)) end
end

autoload :ImageComparisonResultsEvent, "org/allbinary/media/image/comparison/ImageComparisonResultsEvent" unless const_defined?(:ImageComparisonResultsEvent, false)

end; end; end; end; end


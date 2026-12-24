# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.input

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Input

class AndroidNumberKeyToJ2MECanvasNumberKey
    

    def self.init()
        @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap[::Android::View::KeyEvent::KEYCODE_0] = ::Javax::Microedition::Lcdui::Canvas::KEY_NUM0
        @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap[::Android::View::KeyEvent::KEYCODE_1] = ::Javax::Microedition::Lcdui::Canvas::KEY_NUM1
        @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap[::Android::View::KeyEvent::KEYCODE_2] = ::Javax::Microedition::Lcdui::Canvas::KEY_NUM2
        @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap[::Android::View::KeyEvent::KEYCODE_3] = ::Javax::Microedition::Lcdui::Canvas::KEY_NUM3
        @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap[::Android::View::KeyEvent::KEYCODE_4] = ::Javax::Microedition::Lcdui::Canvas::KEY_NUM4
        @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap[::Android::View::KeyEvent::KEYCODE_5] = ::Javax::Microedition::Lcdui::Canvas::KEY_NUM5
        @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap[::Android::View::KeyEvent::KEYCODE_6] = ::Javax::Microedition::Lcdui::Canvas::KEY_NUM6
        @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap[::Android::View::KeyEvent::KEYCODE_7] = ::Javax::Microedition::Lcdui::Canvas::KEY_NUM7
        @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap[::Android::View::KeyEvent::KEYCODE_8] = ::Javax::Microedition::Lcdui::Canvas::KEY_NUM8
        @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap[::Android::View::KeyEvent::KEYCODE_9] = ::Javax::Microedition::Lcdui::Canvas::KEY_NUM9
    end
    

    def initialize()
    end
    

    def self.getKey(key)
        if key < @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap.length
            value = @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap[key]
            if value != 0
                return value
            end
        end
        return key
    end

    def self.androidtoJavaMicroEditionKeyMap()
        AndroidNumberKeyToJ2MECanvasNumberKey.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap) ? @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap : nil
    end

    def self.androidtoJavaMicroEditionKeyMap=(value)
        AndroidNumberKeyToJ2MECanvasNumberKey.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_input_AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap = (Array.new(17, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AndroidNumberKeyToJ2MECanvasNumberKey.java_static_fields
            return AndroidNumberKeyToJ2MECanvasNumberKey.const_get(name, false) if AndroidNumberKeyToJ2MECanvasNumberKey.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Canvas, "javax/microedition/lcdui/Canvas" unless const_defined?(:Canvas, false); end; end; end
module ::Android; module View; autoload :KeyEvent, "android/view/KeyEvent" unless const_defined?(:KeyEvent, false); end; end

begin
    AndroidNumberKeyToJ2MECanvasNumberKey.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end


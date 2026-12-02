#!/usr/bin/env ruby
# frozen_string_literal: true

require 'rexml/document'

HYPR_MODS = 'shift ctrl meta alt'

def expand_stroke(stroke)
  s = stroke.strip
  if s.upcase.start_with?('HYPR +')
    rest = s.split('+', 2)[1].strip.downcase
    "#{HYPR_MODS} #{rest}"
  else
    s.downcase
  end
end

def compact_stroke(stroke)
  s = stroke.strip.downcase
  if s.start_with?("#{HYPR_MODS} ")
    "HYPR + #{s[(HYPR_MODS.length + 1)..]}"
  else
    s
  end
end

def to_xml(ini_path, xml_path)
  name = 'IJ JPace C979'
  parent = 'Default for GNOME'
  section = nil
  shortcuts = {}

  File.readlines(ini_path, chomp: true).each do |line|
    stripped = line.strip
    next if stripped.empty? || stripped.start_with?('#', ';')

    if stripped.start_with?('[') && stripped.end_with?(']')
      section = stripped[1..-2].strip
      next
    end

    key, val = stripped.split('=', 2).map(&:strip)
    next unless key && val

    case section
    when 'keymap'
      name = val if key == 'name'
      parent = val if key == 'parent'
    when 'shortcuts'
      shortcuts[key] = val
    end
  end

  doc = REXML::Document.new
  root = doc.add_element('keymap', { 'version' => '1', 'name' => name, 'parent' => parent })

  shortcuts.keys.sort.each do |action_id|
    action_el = root.add_element('action', { 'id' => action_id })
    raw_val = shortcuts[action_id]
    next if raw_val == '-' || raw_val.empty?

    raw_val.split('|').each do |binding|
      parts = binding.split(',').map(&:strip).reject(&:empty?)
      attrs = { 'first-keystroke' => expand_stroke(parts[0]) }
      attrs['second-keystroke'] = expand_stroke(parts[1]) if parts.size > 1
      action_el.add_element('keyboard-shortcut', attrs)
    end
  end

  formatter = REXML::Formatters::Pretty.new(2)
  formatter.compact = true
  output = +''
  formatter.write(doc, output)

  File.write(xml_path, "#{output}\n")
  puts "Wrote #{xml_path}"
end

def from_xml(xml_path, ini_path)
  doc = REXML::Document.new(File.read(xml_path))
  root = doc.root

  lines = [
    '[keymap]',
    "name = #{root.attributes['name'] || 'IJ JPace C979'}",
    "parent = #{root.attributes['parent'] || 'Default for GNOME'}",
    '',
    '[shortcuts]'
  ]

  actions = root.elements.to_a('action').sort_by { |el| el.attributes['id'] }
  actions.each do |action_el|
    action_id = action_el.attributes['id']
    sc_elements = action_el.elements.to_a('keyboard-shortcut')

    if sc_elements.empty?
      lines << "#{action_id} = -"
      next
    end

    formatted = sc_elements.map do |sc|
      first = compact_stroke(sc.attributes['first-keystroke'])
      second = sc.attributes['second-keystroke']
      second ? "#{first}, #{compact_stroke(second)}" : first
    end

    lines << "#{action_id} = #{formatted.join(' | ')}"
  end

  File.write(ini_path, "#{lines.join("\n")}\n")
  puts "Wrote #{ini_path}"
end

cmd, src, dst = ARGV
unless %w[to-xml from-xml].include?(cmd) && src && dst
  warn 'Usage: ruby keymap_sync.rb [to-xml|from-xml] <input> <output>'
  exit 1
end

cmd == 'to-xml' ? to_xml(src, dst) : from_xml(src, dst)

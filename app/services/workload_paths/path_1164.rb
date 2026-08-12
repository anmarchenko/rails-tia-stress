# frozen_string_literal: true

module WorkloadPaths
  class Path1164
    INDEX = 1164
    MODEL_OFFSETS = [15, 179, 99, 53, 163, 31, 76, 11, 181].freeze
    SALT = 44190
    SHIFT = 12
    WINDOW = 4
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1164-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

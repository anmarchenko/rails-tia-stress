# frozen_string_literal: true

module WorkloadPaths
  class Path2441
    INDEX = 2441
    MODEL_OFFSETS = [40, 195, 27, 44, 141, 56, 53, 6, 149, 5, 73, 59].freeze
    SALT = 49837
    SHIFT = 1
    WINDOW = 3
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2441-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

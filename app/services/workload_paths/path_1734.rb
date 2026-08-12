# frozen_string_literal: true

module WorkloadPaths
  class Path1734
    INDEX = 1734
    MODEL_OFFSETS = [85, 94, 79, 184, 60, 93, 180, 80, 14, 133, 29, 164].freeze
    SALT = 46358
    SHIFT = 13
    WINDOW = 5
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1734-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

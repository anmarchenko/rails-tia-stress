# frozen_string_literal: true

module WorkloadPaths
  class Path3410
    INDEX = 3410
    MODEL_OFFSETS = [9, 143, 28, 83, 25, 99, 74, 195, 198, 32, 69, 90].freeze
    SALT = 14565
    SHIFT = 23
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
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3410-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

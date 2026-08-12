# frozen_string_literal: true

module WorkloadPaths
  class Path5722
    INDEX = 5722
    MODEL_OFFSETS = [63, 108, 28, 54, 58, 84, 121, 53, 9, 141, 39, 75].freeze
    SALT = 36561
    SHIFT = 3
    WINDOW = 5
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5722-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

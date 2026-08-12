# frozen_string_literal: true

module WorkloadPaths
  class Path4930
    INDEX = 4930
    MODEL_OFFSETS = [99, 84, 188, 91, 101, 129, 30, 69, 40, 116, 15].freeze
    SALT = 15057
    SHIFT = 7
    WINDOW = 3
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
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4930-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

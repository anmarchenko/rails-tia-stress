# frozen_string_literal: true

module WorkloadPaths
  class Path4123
    INDEX = 4123
    MODEL_OFFSETS = [165, 145, 107, 196, 139, 47, 121, 156, 122, 182, 111, 146].freeze
    SALT = 50394
    SHIFT = 16
    WINDOW = 4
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
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4123-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

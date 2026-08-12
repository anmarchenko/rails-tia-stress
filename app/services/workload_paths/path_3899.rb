# frozen_string_literal: true

module WorkloadPaths
  class Path3899
    INDEX = 3899
    MODEL_OFFSETS = [47, 138, 10, 188, 123, 40, 151, 179, 135, 98].freeze
    SALT = 13609
    SHIFT = 11
    WINDOW = 4
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3899-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

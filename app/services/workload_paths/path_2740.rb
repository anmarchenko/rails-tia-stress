# frozen_string_literal: true

module WorkloadPaths
  class Path2740
    INDEX = 2740
    MODEL_OFFSETS = [147, 160, 64, 54, 193, 166, 145, 151, 134, 44, 139].freeze
    SALT = 22383
    SHIFT = 23
    WINDOW = 3
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2740-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

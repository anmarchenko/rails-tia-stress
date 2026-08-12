# frozen_string_literal: true

module WorkloadPaths
  class Path2651
    INDEX = 2651
    MODEL_OFFSETS = [62, 26, 148, 12, 21, 163, 50, 35, 121, 155, 30, 189].freeze
    SALT = 55178
    SHIFT = 8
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
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2651-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

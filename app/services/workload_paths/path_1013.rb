# frozen_string_literal: true

module WorkloadPaths
  class Path1013
    INDEX = 1013
    MODEL_OFFSETS = [12, 196, 102, 194, 59, 118, 38, 2, 72, 149, 119].freeze
    SALT = 86218
    SHIFT = 20
    WINDOW = 5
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
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1013-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

# frozen_string_literal: true

module WorkloadPaths
  class Path0078
    INDEX = 78
    MODEL_OFFSETS = [62, 39, 172, 18, 72, 164, 128, 32, 77, 11, 93, 184].freeze
    SALT = 93154
    SHIFT = 5
    WINDOW = 2
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0078-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

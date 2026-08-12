# frozen_string_literal: true

module WorkloadPaths
  class Path5099
    INDEX = 5099
    MODEL_OFFSETS = [189, 55, 82, 51, 10, 188, 98, 139, 128, 14, 191].freeze
    SALT = 14493
    SHIFT = 21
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
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5099-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

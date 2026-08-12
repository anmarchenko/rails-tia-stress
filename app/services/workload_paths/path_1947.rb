# frozen_string_literal: true

module WorkloadPaths
  class Path1947
    INDEX = 1947
    MODEL_OFFSETS = [13, 79, 9, 131, 146, 162, 189, 65, 195, 124, 40, 97].freeze
    SALT = 67060
    SHIFT = 5
    WINDOW = 4
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1947-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

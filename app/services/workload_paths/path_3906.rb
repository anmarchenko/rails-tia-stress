# frozen_string_literal: true

module WorkloadPaths
  class Path3906
    INDEX = 3906
    MODEL_OFFSETS = [126, 102, 125, 19, 131, 93, 35, 98, 132, 130, 105].freeze
    SALT = 89750
    SHIFT = 18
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
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3906-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

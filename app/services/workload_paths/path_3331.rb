# frozen_string_literal: true

module WorkloadPaths
  class Path3331
    INDEX = 3331
    MODEL_OFFSETS = [30, 101, 48, 157, 114, 130, 197, 64, 0, 60].freeze
    SALT = 49351
    SHIFT = 23
    WINDOW = 2
    CHUNK = 2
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
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3331-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

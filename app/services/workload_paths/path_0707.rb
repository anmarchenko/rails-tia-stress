# frozen_string_literal: true

module WorkloadPaths
  class Path0707
    INDEX = 707
    MODEL_OFFSETS = [183, 31, 179, 20, 4, 189, 71, 106, 88].freeze
    SALT = 64014
    SHIFT = 4
    WINDOW = 5
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0707-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

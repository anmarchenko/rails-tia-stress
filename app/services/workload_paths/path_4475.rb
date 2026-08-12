# frozen_string_literal: true

module WorkloadPaths
  class Path4475
    INDEX = 4475
    MODEL_OFFSETS = [121, 183, 19, 173, 74, 152, 108, 177, 90, 29, 11, 169].freeze
    SALT = 97316
    SHIFT = 4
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
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4475-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

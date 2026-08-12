# frozen_string_literal: true

module WorkloadPaths
  class Path2662
    INDEX = 2662
    MODEL_OFFSETS = [61, 11, 198, 115, 190, 26, 14, 51, 49, 194, 42, 139].freeze
    SALT = 40784
    SHIFT = 7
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
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2662-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

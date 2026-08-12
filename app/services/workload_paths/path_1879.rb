# frozen_string_literal: true

module WorkloadPaths
  class Path1879
    INDEX = 1879
    MODEL_OFFSETS = [193, 145, 78, 89, 110, 148, 153, 81, 34, 107, 147, 39].freeze
    SALT = 40766
    SHIFT = 12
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
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1879-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

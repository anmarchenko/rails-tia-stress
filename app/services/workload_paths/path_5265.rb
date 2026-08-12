# frozen_string_literal: true

module WorkloadPaths
  class Path5265
    INDEX = 5265
    MODEL_OFFSETS = [43, 95, 168, 64, 170, 142, 52, 58, 152].freeze
    SALT = 26414
    SHIFT = 17
    WINDOW = 2
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5265-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

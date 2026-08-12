# frozen_string_literal: true

module WorkloadPaths
  class Path1062
    INDEX = 1062
    MODEL_OFFSETS = [8, 149, 38, 20, 70, 138, 61, 3, 105, 65, 82, 178].freeze
    SALT = 35994
    SHIFT = 15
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
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1062-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

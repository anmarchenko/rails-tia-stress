# frozen_string_literal: true

module WorkloadPaths
  class Path1739
    INDEX = 1739
    MODEL_OFFSETS = [24, 47, 22, 4, 5, 136, 88, 138, 108, 169, 148].freeze
    SALT = 30800
    SHIFT = 18
    WINDOW = 5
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
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1739-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

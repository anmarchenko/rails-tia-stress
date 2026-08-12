# frozen_string_literal: true

module WorkloadPaths
  class Path4812
    INDEX = 4812
    MODEL_OFFSETS = [150, 65, 66, 126, 11, 55, 54, 3, 38, 182, 12].freeze
    SALT = 62189
    SHIFT = 14
    WINDOW = 2
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4812-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

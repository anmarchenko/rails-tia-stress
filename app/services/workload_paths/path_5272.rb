# frozen_string_literal: true

module WorkloadPaths
  class Path5272
    INDEX = 5272
    MODEL_OFFSETS = [89, 36, 166, 71, 193, 80, 106, 197, 153, 13, 194, 137].freeze
    SALT = 64842
    SHIFT = 20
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
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5272-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

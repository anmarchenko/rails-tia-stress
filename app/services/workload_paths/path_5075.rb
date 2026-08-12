# frozen_string_literal: true

module WorkloadPaths
  class Path5075
    INDEX = 5075
    MODEL_OFFSETS = [192, 94, 125, 100, 89, 44, 116, 74, 179, 0, 172, 191].freeze
    SALT = 25693
    SHIFT = 13
    WINDOW = 5
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5075-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

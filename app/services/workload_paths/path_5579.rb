# frozen_string_literal: true

module WorkloadPaths
  class Path5579
    INDEX = 5579
    MODEL_OFFSETS = [112, 199, 121, 182, 29, 127, 124, 47, 184, 185, 178].freeze
    SALT = 79725
    SHIFT = 4
    WINDOW = 4
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5579-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

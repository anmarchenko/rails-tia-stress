# frozen_string_literal: true

module WorkloadPaths
  class Path0748
    INDEX = 748
    MODEL_OFFSETS = [10, 139, 52, 38, 117, 147, 157, 18, 45, 123, 107].freeze
    SALT = 22484
    SHIFT = 3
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
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0748-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

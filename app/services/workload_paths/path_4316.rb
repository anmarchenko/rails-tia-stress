# frozen_string_literal: true

module WorkloadPaths
  class Path4316
    INDEX = 4316
    MODEL_OFFSETS = [34, 27, 118, 123, 189, 41, 115, 164, 145, 20].freeze
    SALT = 41872
    SHIFT = 22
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
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4316-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

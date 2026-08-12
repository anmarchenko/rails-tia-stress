# frozen_string_literal: true

module WorkloadPaths
  class Path2233
    INDEX = 2233
    MODEL_OFFSETS = [10, 161, 179, 60, 32, 54, 126, 118, 166, 56, 190].freeze
    SALT = 82052
    SHIFT = 10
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
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2233-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

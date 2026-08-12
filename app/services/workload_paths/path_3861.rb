# frozen_string_literal: true

module WorkloadPaths
  class Path3861
    INDEX = 3861
    MODEL_OFFSETS = [147, 134, 15, 95, 7, 108, 60, 11, 184, 185, 93].freeze
    SALT = 58513
    SHIFT = 11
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
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3861-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

# frozen_string_literal: true

module WorkloadPaths
  class Path0148
    INDEX = 148
    MODEL_OFFSETS = [126, 32, 147, 52, 165, 33, 157, 173, 61, 155, 13, 14].freeze
    SALT = 18851
    SHIFT = 9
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
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0148-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end

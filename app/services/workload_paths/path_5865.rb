# frozen_string_literal: true

module WorkloadPaths
  class Path5865
    INDEX = 5865
    MODEL_OFFSETS = [112, 122, 155, 180, 64, 74, 108, 157, 9, 66, 175].freeze
    SALT = 81948
    SHIFT = 14
    WINDOW = 3
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5865-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
